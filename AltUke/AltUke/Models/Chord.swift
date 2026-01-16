import Foundation

enum ChordType: String, CaseIterable, Codable, Identifiable {
    case major = "Major"
    case minor = "minor"
    case dominant7 = "7"
    case major7 = "maj7"
    case minor7 = "m7"
    case diminished = "dim"
    case augmented = "aug"
    case sus4 = "sus4"

    var id: String { rawValue }

    var intervals: [Int] {
        switch self {
        case .major: [0, 4, 7]
        case .minor: [0, 3, 7]
        case .dominant7: [0, 4, 7, 10]
        case .major7: [0, 4, 7, 11]
        case .minor7: [0, 3, 7, 10]
        case .diminished: [0, 3, 6]
        case .augmented: [0, 4, 8]
        case .sus4: [0, 5, 7]
        }
    }

    var displaySuffix: String {
        switch self {
        case .major: ""
        case .minor: "m"
        case .dominant7: "7"
        case .major7: "maj7"
        case .minor7: "m7"
        case .diminished: "dim"
        case .augmented: "aug"
        case .sus4: "sus4"
        }
    }
}

struct Chord: Identifiable, Equatable, Hashable {
    let id: UUID
    let root: Pitch
    let type: ChordType

    init(root: Pitch, type: ChordType) {
        self.id = UUID()
        self.root = root
        self.type = type
    }

    var displayName: String {
        "\(root.displayName)\(type.displaySuffix)"
    }

    var chordTones: [Pitch] {
        type.intervals.map { root.transposed(by: $0) }
    }

    func containsPitch(_ pitch: Pitch) -> Bool {
        chordTones.contains(pitch)
    }
}
