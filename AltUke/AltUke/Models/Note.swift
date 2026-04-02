import Foundation

struct Note: Equatable, Hashable, Codable {
    let pitch: Pitch
    let octave: Int

    var displayName: String {
        "\(pitch.displayName)\(octave)"
    }

    var midiNumber: Int {
        (octave + 1) * 12 + pitch.rawValue
    }

    func transposed(by semitones: Int) -> Note {
        let totalSemitones = pitch.rawValue + semitones
        let newPitchValue = ((totalSemitones % 12) + 12) % 12
        let newOctave = octave + (totalSemitones >= 0
            ? totalSemitones / 12
            : (totalSemitones - 11) / 12)
        let newPitch = Pitch(rawValue: newPitchValue) ?? .c

        return Note(pitch: newPitch, octave: newOctave)
    }
}
