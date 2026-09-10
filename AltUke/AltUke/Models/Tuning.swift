import Foundation

struct Tuning: Identifiable, Equatable, Hashable, Codable {
    let id: UUID
    let name: String
    let icon: String
    let strings: [Pitch]
    let isBuiltIn: Bool

    init(
        id: UUID = UUID(),
        name: String,
        icon: String,
        strings: [Pitch],
        isBuiltIn: Bool = true
    ) {
        self.id = id
        self.name = name
        self.icon = icon
        self.strings = strings
        self.isBuiltIn = isBuiltIn
    }

    var notesString: String {
        strings.map { $0.displayName }.joined(separator: "-")
    }

    func notes(isLowG: Bool) -> [Note] {
        strings.enumerated().map { index, pitch in
            let octave = (index == 0 && isLowG) ? 3 : 4
            return Note(pitch: pitch, octave: octave)
        }
    }

    func noteAt(string: Int, fret: Int, isLowG: Bool) -> Note {
        let allNotes = notes(isLowG: isLowG)

        guard string >= 0, string < allNotes.count else {
            return Note(pitch: .c, octave: 4)
        }

        return allNotes[string].transposed(by: fret)
    }
}
