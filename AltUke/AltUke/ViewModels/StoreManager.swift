import Foundation
import StoreKit

@MainActor
@Observable
final class StoreManager {
    private(set) var products: [Product] = []
    private(set) var purchasedProductIDs: Set<String> = []
    private(set) var isLoading = false
    private(set) var productLoadFailed = false
    private(set) var hasResolvedEntitlements = false

    static let proProductID = "com.altuke.pro"
    private let productIDs = [StoreManager.proProductID]

    @ObservationIgnored private var transactionListener: Task<Void, Never>?

    var isPro: Bool {
        purchasedProductIDs.contains(Self.proProductID)
    }

    init() {
        transactionListener = listenForTransactions()

        Task {
            await loadProducts()
            await updatePurchasedProducts()
        }
    }

    deinit {
        transactionListener?.cancel()
    }

    func loadProducts() async {
        isLoading = true
        productLoadFailed = false

        do {
            products = try await Product.products(for: productIDs)
        } catch {
            productLoadFailed = true

            #if DEBUG
            print("Failed to load products: \(error)")
            #endif
        }

        isLoading = false
    }

    func purchase(_ product: Product) async throws -> Bool {
        let result = try await product.purchase()

        switch result {
        case .success(let verification):
            let transaction = try checkVerified(verification)
            await transaction.finish()
            await updatePurchasedProducts()
            return true

        case .userCancelled:
            return false

        case .pending:
            return false

        @unknown default:
            return false
        }
    }

    func restorePurchases() async {
        await updatePurchasedProducts()
    }

    private func updatePurchasedProducts() async {
        defer { hasResolvedEntitlements = true }

        var validIDs: Set<String> = []

        for await result in Transaction.currentEntitlements {
            if case .verified(let transaction) = result {
                if transaction.revocationDate == nil {
                    validIDs.insert(transaction.productID)
                }
            }
        }

        purchasedProductIDs = validIDs
    }

    private func listenForTransactions() -> Task<Void, Never> {
        Task { [weak self] in
            for await result in Transaction.updates {
                if Task.isCancelled {
                    return
                }

                guard let self else {
                    return
                }

                if case .verified(let transaction) = result {
                    await self.updatePurchasedProducts()
                    await transaction.finish()
                }
            }
        }
    }

    private func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .unverified:
            throw StoreError.failedVerification

        case .verified(let safe):
            return safe
        }
    }
}

enum StoreError: Error {
    case failedVerification
}
