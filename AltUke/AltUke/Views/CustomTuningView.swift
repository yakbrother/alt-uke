import SwiftUI

struct CustomTuningView: View {
    @Environment(TuningManager.self) private var tuningManager
    @Environment(StoreManager.self) private var storeManager
    @Environment(\.dismiss) private var dismiss

    @State private var tuningName = ""
    @State private var string1: Pitch = .g
    @State private var string2: Pitch = .c
    @State private var string3: Pitch = .e
    @State private var string4: Pitch = .a

    private var canSave: Bool {
        !tuningName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            if !storeManager.hasResolvedEntitlements {
                ContentUnavailableView(
                    "Checking Access",
                    systemImage: "hourglass",
                    description: Text("Verifying your Pro entitlement.")
                )
                .gothicBackground()
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Close") {
                            dismiss()
                        }
                    }
                }
                .gothicToolbar()
            } else if storeManager.isPro {
                formContent
            } else {
                ContentUnavailableView(
                    "Pro Feature",
                    systemImage: "lock.fill",
                    description: Text("Upgrade to Pro to create custom tunings.")
                )
                .gothicBackground()
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Close") {
                            dismiss()
                        }
                    }
                }
                .gothicToolbar()
            }
        }
    }

    private var formContent: some View {
        Form {
            Section {
                TextField("Enter name", text: $tuningName)
                    .foregroundStyle(GothicTheme.Colors.ivory)
                    .onChange(of: tuningName) { _, newValue in
                        if newValue.count > 50 {
                            tuningName = String(newValue.prefix(50))
                        }
                    }
            } header: {
                GothicSectionHeader(title: "Tuning Name")
            }
            .listRowBackground(GothicTheme.Colors.surface)

            Section {
                pitchPicker(label: "String 4 (Top)", selection: $string1)
                pitchPicker(label: "String 3", selection: $string2)
                pitchPicker(label: "String 2", selection: $string3)
                pitchPicker(label: "String 1 (Bottom)", selection: $string4)
            } header: {
                GothicSectionHeader(title: "String Notes (4th to 1st)")
            }
            .listRowBackground(GothicTheme.Colors.surface)

            Section {
                HStack(spacing: 15) {
                    ForEach(
                        Array([string1, string2, string3, string4].enumerated()),
                        id: \.offset
                    ) { _, pitch in
                        ZStack {
                            Circle()
                                .fill(GothicTheme.Colors.surface)

                            Circle()
                                .stroke(GothicTheme.Colors.goldDark.opacity(0.5), lineWidth: 1)

                            Text(pitch.displayName)
                                .font(.system(.headline, design: .serif))
                                .foregroundStyle(GothicTheme.Colors.ivory)
                        }
                        .frame(width: 50, height: 50)
                        .shadow(color: GothicTheme.Colors.gold.opacity(0.15), radius: 4, x: 0, y: 1)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
            } header: {
                GothicSectionHeader(title: "Preview")
            }
            .listRowBackground(GothicTheme.Colors.surface)
        }
        .scrollContentBackground(.hidden)
        .gothicBackground()
        .navigationTitle("Custom Tuning")
        .navigationBarTitleDisplayMode(.inline)
        .gothicToolbar()
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") {
                    dismiss()
                }
                .foregroundStyle(GothicTheme.Colors.ivory)
            }

            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    saveTuning()
                }
                .foregroundStyle(GothicTheme.Colors.gold)
                .disabled(!canSave)
            }
        }
    }

    private func pitchPicker(label: String, selection: Binding<Pitch>) -> some View {
        Picker(label, selection: selection) {
            ForEach(Pitch.allCases, id: \.self) { pitch in
                Text(pitch.displayName).tag(pitch)
            }
        }
        .foregroundStyle(GothicTheme.Colors.ivory)
    }

    private func saveTuning() {
        let tuning = Tuning(
            name: tuningName.trimmingCharacters(in: .whitespaces),
            icon: "slider.horizontal.3",
            strings: [string1, string2, string3, string4],
            isBuiltIn: false
        )

        tuningManager.addCustomTuning(tuning)
        tuningManager.selectTuning(tuning)
        dismiss()
    }
}

#Preview {
    CustomTuningView()
        .environment(TuningManager())
        .environment(StoreManager())
}
