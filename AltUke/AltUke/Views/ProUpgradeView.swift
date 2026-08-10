import SwiftUI

struct ProUpgradeView: View {
    @Environment(StoreManager.self) private var storeManager
    @Environment(\.dismiss) private var dismiss

    @State private var isPurchasing = false
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 32) {
                    headerSection

                    featuresSection

                    purchaseButton
                }
                .padding()
            }
            .gothicBackground()
            .navigationTitle("Upgrade to Pro")
            .navigationBarTitleDisplayMode(.inline)
            .gothicToolbar()
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                    .foregroundStyle(GothicTheme.Colors.ivory)
                }
            }
            .alert("Purchase Error", isPresented: .init(
                get: { errorMessage != nil },
                set: { if !$0 { errorMessage = nil } }
            )) {
                Button("OK", role: .cancel) {}
            } message: {
                if let errorMessage {
                    Text(errorMessage)
                }
            }
        }
    }

    private var headerSection: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [GothicTheme.Colors.gold.opacity(0.2), .clear],
                            center: .center,
                            startRadius: 10,
                            endRadius: 60
                        )
                    )
                    .frame(width: 120, height: 120)

                Image(systemName: "crown.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(GothicTheme.Colors.gold)
            }

            Text("Unlock Pro Features")
                .font(GothicTheme.Typography.cardTitle)
                .foregroundStyle(GothicTheme.Colors.ivory)

            Text("Create unlimited custom tunings and explore chords in any configuration.")
                .font(.subheadline)
                .foregroundStyle(GothicTheme.Colors.ivorySecondary)
                .multilineTextAlignment(.center)
        }
        .padding(.vertical)
    }

    private var featuresSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            FeatureRow(
                icon: "slider.horizontal.3",
                title: "Custom Tunings",
                description: "Create and save your own tuning configurations"
            )

            FeatureRow(
                icon: "wand.and.stars",
                title: "Auto-Generated Chords",
                description: "Chord shapes calculated for any tuning"
            )

            FeatureRow(
                icon: "infinity",
                title: "Unlimited Saves",
                description: "Save as many custom tunings as you want"
            )

            FeatureRow(
                icon: "heart.fill",
                title: "Support Development",
                description: "Help us keep improving AltUke"
            )
        }
        .padding()
        .gothicCard(cornerRadius: 16)
    }

    private var purchaseButton: some View {
        VStack(spacing: 12) {
            Button {
                purchasePro()
            } label: {
                HStack {
                    if isPurchasing {
                        ProgressView()
                            .tint(GothicTheme.Colors.background)
                    } else {
                        Text(purchaseButtonTitle)
                            .font(.system(.headline, design: .serif))
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(GothicTheme.Gradients.goldButton)
                .foregroundStyle(GothicTheme.Colors.background)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .shadow(color: GothicTheme.Colors.gold.opacity(0.3), radius: 8, x: 0, y: 4)
            }
            .disabled(isPurchasing || storeManager.isLoading || storeManager.products.isEmpty)

            Button("Restore Purchases") {
                restorePurchases()
            }
            .font(.subheadline)
            .foregroundStyle(GothicTheme.Colors.ivorySecondary)
        }
    }

    private var purchaseButtonTitle: String {
        if let product = storeManager.products.first {
            return "Unlock Pro - \(product.displayPrice)"
        }

        return "Unlock Pro"
    }

    private func purchasePro() {
        guard let product = storeManager.products.first else {
            errorMessage = storeManager.productLoadFailed
                ? "Couldn't reach the App Store. Please check your connection and try again."
                : "Unable to load purchase options. Please try again in a moment."

            return
        }

        isPurchasing = true

        Task {
            do {
                let success = try await storeManager.purchase(product)

                if success {
                    dismiss()
                }
            } catch {
                errorMessage = "Purchase could not be completed. Please try again."
            }

            isPurchasing = false
        }
    }

    private func restorePurchases() {
        isPurchasing = true

        Task {
            await storeManager.restorePurchases()
            isPurchasing = false

            if storeManager.isPro {
                dismiss()
            }
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(GothicTheme.Colors.gold)
                .frame(width: 30)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(GothicTheme.Typography.label)
                    .foregroundStyle(GothicTheme.Colors.ivory)

                Text(description)
                    .font(GothicTheme.Typography.caption)
                    .foregroundStyle(GothicTheme.Colors.ivorySecondary)
            }
        }
    }
}

#Preview {
    ProUpgradeView()
        .environment(StoreManager())
}
