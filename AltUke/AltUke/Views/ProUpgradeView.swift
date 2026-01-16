import SwiftUI

struct ProUpgradeView: View {
    @Environment(TuningManager.self) private var tuningManager
    @Environment(\.dismiss) private var dismiss

    @State private var isPurchasing = false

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
            .navigationTitle("Upgrade to Pro")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
        }
    }

    private var headerSection: some View {
        VStack(spacing: 16) {
            Image(systemName: "star.circle.fill")
                .font(.system(size: 60))
                .foregroundStyle(.orange)

            Text("Unlock Pro Features")
                .font(.title2.weight(.bold))

            Text("Create unlimited custom tunings and explore chords in any configuration.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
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
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var purchaseButton: some View {
        VStack(spacing: 12) {
            Button {
                purchasePro()
            } label: {
                HStack {
                    if isPurchasing {
                        ProgressView()
                            .tint(.white)
                    } else {
                        Text("Unlock Pro - $2.99")
                            .font(.headline)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.orange)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .disabled(isPurchasing)

            Button("Restore Purchases") {
                restorePurchases()
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)
        }
    }

    private func purchasePro() {
        isPurchasing = true

        // Simulated purchase - replace with actual StoreKit 2 implementation
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            tuningManager.isPro = true
            isPurchasing = false
            dismiss()
        }
    }

    private func restorePurchases() {
        // Simulated restore - replace with actual StoreKit 2 implementation
        isPurchasing = true

        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            isPurchasing = false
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
                .foregroundStyle(.orange)
                .frame(width: 30)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.weight(.semibold))

                Text(description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    ProUpgradeView()
        .environment(TuningManager())
}
