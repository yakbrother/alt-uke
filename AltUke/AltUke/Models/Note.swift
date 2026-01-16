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
        let newOctave = octave + totalSemitones / 12
        let newPitchValue = totalSemitones % 12
        let normalizedPitch = newPitchValue < 0 ? newPitchValue + 12 : newPitchValue
        let newPitch = Pitch(rawValue: normalizedPitch) ?? .c

        return Note(pitch: newPitch, octave: newOctave)
    }
}
