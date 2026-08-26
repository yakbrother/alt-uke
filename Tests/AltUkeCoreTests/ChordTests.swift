import XCTest
@testable import AltUkeCore

final class ChordTests: XCTestCase {
    func testIntervalsForEveryChordType() {
        XCTAssertEqual(ChordType.major.intervals, [0, 4, 7])
        XCTAssertEqual(ChordType.minor.intervals, [0, 3, 7])
        XCTAssertEqual(ChordType.dominant7.intervals, [0, 4, 7, 10])
        XCTAssertEqual(ChordType.major7.intervals, [0, 4, 7, 11])
        XCTAssertEqual(ChordType.minor7.intervals, [0, 3, 7, 10])
        XCTAssertEqual(ChordType.diminished.intervals, [0, 3, 6])
        XCTAssertEqual(ChordType.augmented.intervals, [0, 4, 8])
        XCTAssertEqual(ChordType.sus4.intervals, [0, 5, 7])
    }

    func testChordTonesForCMajor() {
        let chord = Chord(root: .c, type: .major)
        XCTAssertEqual(Set(chord.chordTones), Set([Pitch.c, .e, .g]))
    }

    func testChordTonesForAMinor() {
        let chord = Chord(root: .a, type: .minor)
        XCTAssertEqual(Set(chord.chordTones), Set([Pitch.a, .c, .e]))
    }

    func testContainsPitch() {
        let chord = Chord(root: .c, type: .major)
        XCTAssertTrue(chord.containsPitch(.e))
        XCTAssertFalse(chord.containsPitch(.d))
    }

    func testDisplayName() {
        XCTAssertEqual(Chord(root: .c, type: .major).displayName, "C")
        XCTAssertEqual(Chord(root: .c, type: .minor).displayName, "Cm")
        XCTAssertEqual(Chord(root: .g, type: .dominant7).displayName, "G7")
    }
}
