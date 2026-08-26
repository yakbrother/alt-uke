import XCTest
@testable import AltUkeCore

final class ChordEngineTests: XCTestCase {
    func testCMajorInStandardTuningReturnsExpectedShapesInPlayabilityOrder() {
        let chord = Chord(root: .c, type: .major)
        let shapes = ChordEngine.generateShapes(for: chord, tuning: BuiltInTunings.standard, isLowG: false)

        XCTAssertEqual(shapes.map(\.frets), [
            [0, 0, 0, 3],
            [0, 4, 0, 3],
            [0, 4, 3, 3],
            [5, 4, 3, 3],
        ])
    }

    func testShapesAreSortedByDescendingPlayability() {
        let chord = Chord(root: .g, type: .dominant7)
        let shapes = ChordEngine.generateShapes(for: chord, tuning: BuiltInTunings.standard, isLowG: false)

        let scores = shapes.map(\.playabilityScore)
        XCTAssertEqual(scores, scores.sorted(by: >))
    }

    func testEveryGeneratedShapeContainsAllChordTonesWithinFretSpanLimit() {
        for tuning in BuiltInTunings.all {
            for isLowG in [false, true] {
                for root in Pitch.allCases {
                    for type in ChordType.allCases {
                        let chord = Chord(root: root, type: type)
                        let shapes = ChordEngine.generateShapes(for: chord, tuning: tuning, isLowG: isLowG)
                        let chordTones = Set(chord.chordTones)

                        for shape in shapes {
                            XCTAssertLessThanOrEqual(shape.fretSpan, ChordEngine.maxFretSpan)
                            XCTAssertEqual(shape.frets.count, tuning.strings.count)

                            let pitchesInShape = Set(shape.frets.enumerated().map { stringIndex, fret in
                                tuning.noteAt(string: stringIndex, fret: fret, isLowG: isLowG).pitch
                            })
                            XCTAssertTrue(chordTones.isSubset(of: pitchesInShape))
                        }
                    }
                }
            }
        }
    }

    func testChordWithFewerStringsThanChordTonesHasNoValidShapes() {
        let singleStringTuning = Tuning(name: "Single String", icon: "music.note", strings: [.c])
        let chord = Chord(root: .c, type: .major)

        let shapes = ChordEngine.generateShapes(for: chord, tuning: singleStringTuning, isLowG: false)

        XCTAssertTrue(shapes.isEmpty)
    }
}
