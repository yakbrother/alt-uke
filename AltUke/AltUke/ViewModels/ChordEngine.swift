import Foundation

struct ChordEngine {
    static let maxFret = 5
    static let maxFretSpan = 4

    static func generateShapes(
        for chord: Chord,
        tuning: Tuning,
        isLowG: Bool
    ) -> [ChordShape] {
        let chordTones = Set(chord.chordTones)
        let stringCount = tuning.strings.count

        var validFrets: [[Int]] = []
        for stringIndex in 0..<stringCount {
            var fretsForString: [Int] = []
            for fret in 0...maxFret {
                let note = tuning.noteAt(string: stringIndex, fret: fret, isLowG: isLowG)
                if chordTones.contains(note.pitch) {
                    fretsForString.append(fret)
                }
            }
            validFrets.append(fretsForString)
        }

        var shapes: [ChordShape] = []
        generateCombinations(
            validFrets: validFrets,
            currentIndex: 0,
            currentShape: [],
            chord: chord,
            chordTones: chordTones,
            tuning: tuning,
            isLowG: isLowG,
            shapes: &shapes
        )

        return shapes.sorted { $0.playabilityScore > $1.playabilityScore }
    }

    private static func generateCombinations(
        validFrets: [[Int]],
        currentIndex: Int,
        currentShape: [Int],
        chord: Chord,
        chordTones: Set<Pitch>,
        tuning: Tuning,
        isLowG: Bool,
        shapes: inout [ChordShape]
    ) {
        if currentIndex == validFrets.count {
            let shape = ChordShape(frets: currentShape, chord: chord)
            if isValidShape(shape, chordTones: chordTones, tuning: tuning, isLowG: isLowG) {
                shapes.append(shape)
            }
            return
        }

        for fret in validFrets[currentIndex] {
            var newShape = currentShape
            newShape.append(fret)
            generateCombinations(
                validFrets: validFrets,
                currentIndex: currentIndex + 1,
                currentShape: newShape,
                chord: chord,
                chordTones: chordTones,
                tuning: tuning,
                isLowG: isLowG,
                shapes: &shapes
            )
        }
    }

    private static func isValidShape(
        _ shape: ChordShape,
        chordTones: Set<Pitch>,
        tuning: Tuning,
        isLowG: Bool
    ) -> Bool {
        if shape.fretSpan > maxFretSpan {
            return false
        }

        var pitchesInShape: Set<Pitch> = []
        for (stringIndex, fret) in shape.frets.enumerated() {
            let note = tuning.noteAt(string: stringIndex, fret: fret, isLowG: isLowG)
            pitchesInShape.insert(note.pitch)
        }

        for tone in chordTones {
            if !pitchesInShape.contains(tone) {
                return false
            }
        }

        return true
    }

    static func allChords(for root: Pitch) -> [Chord] {
        ChordType.allCases.map { Chord(root: root, type: $0) }
    }

    static func allRootChords() -> [[Chord]] {
        Pitch.allCases.map { allChords(for: $0) }
    }
}
