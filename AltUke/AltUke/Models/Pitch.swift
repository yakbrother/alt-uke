import Foundation

enum Pitch: Int, CaseIterable, Codable, Hashable {
    case c = 0
    case cSharp = 1
    case d = 2
    case dSharp = 3
    case e = 4
    case f = 5
    case fSharp = 6
    case g = 7
    case gSharp = 8
    case a = 9
    case aSharp = 10
    case b = 11

    var displayName: String {
        switch self {
        case .c: "C"
        case .cSharp: "C#"
        case .d: "D"
        case .dSharp: "D#"
        case .e: "E"
        case .f: "F"
        case .fSharp: "F#"
        case .g: "G"
        case .gSharp: "G#"
        case .a: "A"
        case .aSharp: "A#"
        case .b: "B"
        }
    }

    var flatName: String {
        switch self {
        case .c: "C"
        case .cSharp: "Db"
        case .d: "D"
        case .dSharp: "Eb"
        case .e: "E"
        case .f: "F"
        case .fSharp: "Gb"
        case .g: "G"
        case .gSharp: "Ab"
        case .a: "A"
        case .aSharp: "Bb"
        case .b: "B"
        }
    }

    func transposed(by semitones: Int) -> Pitch {
        let newValue = (rawValue + semitones) % 12
        let normalized = newValue < 0 ? newValue + 12 : newValue
        return Pitch(rawValue: normalized) ?? .c
    }
}
