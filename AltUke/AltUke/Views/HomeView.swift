import SwiftUI

struct HomeView: View {
    @Environment(TuningManager.self) private var tuningManager
    @Environment(StoreManager.self) private var storeManager
    @State private var showingProUpgrade = false
    @State private var showingCustomTuning = false

    var body: some View {
        @Bindable var manager = tuningManager

        NavigationStack {
            List {
                heroSection

                presetsSection

                proSection
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .gothicBackground()
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("AltUke")
                        .font(GothicTheme.Typography.appTitle)
                        .foregroundStyle(GothicTheme.Colors.gold)
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Toggle(isOn: $manager.isLowG) {
                        Text("Low G")
                            .font(GothicTheme.Typography.caption)
                            .foregroundStyle(GothicTheme.Colors.ivory)
                    }
                    .toggleStyle(.switch)
                    .tint(GothicTheme.Colors.gold)
                }
            }
            .gothicToolbar()
            .listRowSpacing(4)
            .listSectionSeparator(.hidden)
            .sheet(isPresented: $showingProUpgrade) {
                ProUpgradeView()
            }
            .sheet(isPresented: $showingCustomTuning) {
                CustomTuningView()
            }
        }
    }

    private var heroSection: some View {
        Section {
            VStack(spacing: 20) {
                ZStack {
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [GothicTheme.Colors.deepPurple.opacity(0.15), .clear],
                                center: .center,
                                startRadius: 20,
                                endRadius: 120
                            )
                        )
                        .frame(width: 240, height: 240)

                    HStack(spacing: 15) {
                        ForEach(Array(tuningManager.currentNotes.enumerated()), id: \.offset) { _, note in
                            StringDisplay(note: note)
                        }
                    }
                }
                .padding(.vertical, 10)

                Text(tuningManager.currentTuning.name)
                    .font(.system(.footnote, design: .serif))
                    .foregroundStyle(GothicTheme.Colors.ivorySecondary)
            }
            .frame(maxWidth: .infinity)
            .listRowBackground(Color.clear)
            .listRowInsets(EdgeInsets())
        }
    }

    private var presetsSection: some View {
        Section {
            ForEach(BuiltInTunings.all) { tuning in
                NavigationLink(destination: ChordListView(tuning: tuning)) {
                    tuningRow(tuning)
                }
                .listRowBackground(
                    tuningManager.currentTuning.id == tuning.id ?
                        GothicTheme.Colors.gold.opacity(0.12) : GothicTheme.Colors.surface
                )
            }

            ForEach(tuningManager.customTunings) { tuning in
                NavigationLink(destination: ChordListView(tuning: tuning)) {
                    tuningRow(tuning)
                }
                .listRowBackground(
                    tuningManager.currentTuning.id == tuning.id ?
                        GothicTheme.Colors.gold.opacity(0.12) : GothicTheme.Colors.surface
                )
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    Button(role: .destructive) {
                        tuningManager.deleteCustomTuning(tuning)
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                    .tint(GothicTheme.Colors.bloodRed)
                }
            }
        } header: {
            GothicSectionHeader(title: "Tunings", icon: "music.note")
        }
        .listRowSeparatorTint(GothicTheme.Colors.goldDark.opacity(0.15))
    }

    private func tuningRow(_ tuning: Tuning) -> some View {
        HStack {
            Image(systemName: tuning.icon)
                .font(.system(size: 18, weight: .medium))
                .frame(width: 30)
                .foregroundStyle(GothicTheme.Colors.gold)

            VStack(alignment: .leading) {
                Text(tuning.name)
                    .font(.system(.headline, design: .serif))
                    .foregroundStyle(GothicTheme.Colors.ivory)

                Text(tuning.notesString)
                    .font(GothicTheme.Typography.caption)
                    .foregroundStyle(GothicTheme.Colors.ivorySecondary)
            }

            Spacer()

            if tuningManager.currentTuning.id == tuning.id {
                Image(systemName: "checkmark")
                    .foregroundStyle(GothicTheme.Colors.gold)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            tuningManager.selectTuning(tuning)
        }
    }

    private var proSection: some View {
        Section {
            Button {
                // Until updatePurchasedProducts() finishes, purchasedProductIDs is
                // empty and isPro reads false — routing on it alone sends a real Pro
                // customer to the paywall. Send unresolved state to CustomTuningView,
                // which already renders a checking state for exactly this window.
                if !storeManager.hasResolvedEntitlements || storeManager.isPro {
                    showingCustomTuning = true
                } else {
                    showingProUpgrade = true
                }
            } label: {
                HStack {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 18, weight: .medium))
                        .frame(width: 30)
                        .foregroundStyle(GothicTheme.Colors.deepPurple)

                    VStack(alignment: .leading) {
                        Text("Custom Tuning")
                            .font(.system(.headline, design: .serif))
                            .foregroundStyle(GothicTheme.Colors.ivory)

                        Text("Tap to create your own")
                            .font(GothicTheme.Typography.caption)
                            .foregroundStyle(GothicTheme.Colors.ivorySecondary)
                    }

                    Spacer()

                    // Same window: don't flash the PRO upsell badge at a Pro
                    // customer before their entitlements have resolved.
                    if storeManager.hasResolvedEntitlements && !storeManager.isPro {
                        HStack(spacing: 4) {
                            Image(systemName: "crown.fill")
                                .font(.caption2)

                            Text("PRO")
                                .font(.caption2.weight(.bold))
                        }
                        .foregroundStyle(GothicTheme.Colors.gold)
                        .padding(6)
                        .background(GothicTheme.Colors.deepPurple.opacity(0.8))
                        .clipShape(Capsule())
                    }
                }
            }
            .listRowBackground(GothicTheme.Colors.surface)
        }
    }
}

#Preview {
    HomeView()
        .environment(TuningManager())
        .environment(StoreManager())
}
