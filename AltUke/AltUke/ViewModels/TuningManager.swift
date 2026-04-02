import Foundation
import SwiftUI

@Observable
final class TuningManager {
    var currentTuning: Tuning {
        didSet {
            saveTuningId()
        }
    }

    var isLowG: Bool {
        didSet {
            UserDefaults.standard.set(isLowG, forKey: "isLowG")
        }
    }

    var customTunings: [Tuning] = [] {
        didSet {
            saveCustomTunings()
        }
    }

    private let builtInTunings: [Tuning]

    var allTunings: [Tuning] {
        builtInTunings + customTunings
    }

    init() {
        self.builtInTunings = BuiltInTunings.all
        self.isLowG = UserDefaults.standard.bool(forKey: "isLowG")
        self.currentTuning = builtInTunings[0]

        loadCustomTunings()
        loadCurrentTuning()
    }

    var currentNotes: [Note] {
        currentTuning.notes(isLowG: isLowG)
    }

    func selectTuning(_ tuning: Tuning) {
        currentTuning = tuning
    }

    func addCustomTuning(_ tuning: Tuning) {
        customTunings.append(tuning)
    }

    func deleteCustomTuning(_ tuning: Tuning) {
        customTunings.removeAll { $0.id == tuning.id }

        if currentTuning.id == tuning.id {
            currentTuning = builtInTunings[0]
        }
    }

    private func saveTuningId() {
        UserDefaults.standard.set(currentTuning.id.uuidString, forKey: "currentTuningId")
    }

    private func loadCurrentTuning() {
        guard let idString = UserDefaults.standard.string(forKey: "currentTuningId"),
              let id = UUID(uuidString: idString),
              let tuning = allTunings.first(where: { $0.id == id }) else {
            return
        }

        currentTuning = tuning
    }

    private func saveCustomTunings() {
        if let data = try? JSONEncoder().encode(customTunings) {
            UserDefaults.standard.set(data, forKey: "customTunings")
        }
    }

    private func loadCustomTunings() {
        guard let data = UserDefaults.standard.data(forKey: "customTunings") else {
            return
        }

        do {
            let tunings = try JSONDecoder().decode([Tuning].self, from: data)
            customTunings = tunings.filter { tuning in
                tuning.strings.count == 4
                    && !tuning.isBuiltIn
                    && !tuning.name.trimmingCharacters(in: .whitespaces).isEmpty
                    && tuning.name.count <= 50
            }
        } catch {
            customTunings = []
        }
    }
}
