import SwiftUI

struct HomeView: View {
    @Environment(TuningManager.self) private var tuningManager
    @State private var showingProUpgrade = false

    var body: some View {
        @Bindable var manager = tuningManager

        NavigationStack {
            List {
                heroSection

                presetsSection

                proSection
            }
            .listStyle(.insetGrouped)
            .navigationTitle("AltUke")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Toggle(isOn: $manager.isLowG) {
                        Text("Low G")
                            .fontWeight(.medium)
                    }
                    .toggleStyle(.switch)
                }
            }
            .sheet(isPresented: $showingProUpgrade) {
                ProUpgradeView()
            }
        }
    }

    private var heroSection: some View {
        Section {
            VStack(spacing: 20) {
                HStack(spacing: 15) {
                    ForEach(Array(tuningManager.currentNotes.enumerated()), id: \.offset) { _, note in
                        StringDisplay(note: note)
                    }
                }
                .padding(.vertical, 10)

                Text(tuningManager.currentTuning.name)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)
            .listRowBackground(Color.clear)
            .listRowInsets(EdgeInsets())
        }
    }

    private var presetsSection: some View {
        Section(header: Text("Presets")) {
            ForEach(BuiltInTunings.all) { tuning in
                NavigationLink(destination: ChordListView(tuning: tuning)) {
                    tuningRow(tuning)
                }
                .listRowBackground(
                    tuningManager.currentTuning.id == tuning.id ?
                        Color.accentColor.opacity(0.1) : nil
                )
            }

            ForEach(tuningManager.customTunings) { tuning in
                NavigationLink(destination: ChordListView(tuning: tuning)) {
                    tuningRow(tuning)
                }
                .listRowBackground(
                    tuningManager.currentTuning.id == tuning.id ?
                        Color.accentColor.opacity(0.1) : nil
                )
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    Button(role: .destructive) {
                        tuningManager.deleteCustomTuning(tuning)
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }
            }
        }
    }

    private func tuningRow(_ tuning: Tuning) -> some View {
        HStack {
            Image(systemName: tuning.icon)
                .font(.system(size: 18, weight: .medium))
                .frame(width: 30)
                .foregroundStyle(.blue)

            VStack(alignment: .leading) {
                Text(tuning.name)
                    .font(.headline)

                Text(tuning.notesString)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if tuningManager.currentTuning.id == tuning.id {
                Image(systemName: "checkmark")
                    .foregroundStyle(.accentColor)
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
                if tuningManager.isPro {
                    // Navigate to custom tuning
                } else {
                    showingProUpgrade = true
                }
            } label: {
                HStack {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 18, weight: .medium))
                        .frame(width: 30)
                        .foregroundStyle(.orange)

                    VStack(alignment: .leading) {
                        Text("Custom Tuning")
                            .font(.headline)
                            .foregroundStyle(.primary)

                        Text("Tap to create your own")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    if !tuningManager.isPro {
                        HStack(spacing: 4) {
                            Image(systemName: "lock.fill")
                                .font(.caption2)

                            Text("PRO")
                                .font(.caption2.weight(.bold))
                        }
                        .padding(6)
                        .background(.thinMaterial)
                        .clipShape(Capsule())
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView()
        .environment(TuningManager())
}
