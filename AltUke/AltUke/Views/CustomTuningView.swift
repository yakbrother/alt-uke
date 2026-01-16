import SwiftUI

struct CustomTuningView: View {
    @Environment(TuningManager.self) private var tuningManager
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
            Form {
                Section(header: Text("Tuning Name")) {
                    TextField("Enter name", text: $tuningName)
                }

                Section(header: Text("String Notes (4th to 1st)")) {
                    pitchPicker(label: "String 4 (Top)", selection: $string1)
                    pitchPicker(label: "String 3", selection: $string2)
                    pitchPicker(label: "String 2", selection: $string3)
                    pitchPicker(label: "String 1 (Bottom)", selection: $string4)
                }

                Section {
                    HStack(spacing: 15) {
                        ForEach([string1, string2, string3, string4], id: \.self) { pitch in
                            ZStack {
                                Circle()
                                    .fill(Color(UIColor.secondarySystemGroupedBackground))
                                    .shadow(color: .black.opacity(0.1), radius: 3, x: 0, y: 1)

                                Text(pitch.displayName)
                                    .font(.headline)
                            }
                            .frame(width: 50, height: 50)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                } header: {
                    Text("Preview")
                }
            }
            .navigationTitle("Custom Tuning")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveTuning()
                    }
                    .disabled(!canSave)
                }
            }
        }
    }

    private func pitchPicker(label: String, selection: Binding<Pitch>) -> some View {
        Picker(label, selection: selection) {
            ForEach(Pitch.allCases, id: \.self) { pitch in
                Text(pitch.displayName).tag(pitch)
            }
        }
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
}
