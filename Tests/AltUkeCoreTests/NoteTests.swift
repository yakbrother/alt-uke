import XCTest
@testable import AltUkeCore

final class NoteTests: XCTestCase {
    func testDisplayName() {
        XCTAssertEqual(Note(pitch: .g, octave: 4).displayName, "G4")
    }

    func testMidiNumber() {
        XCTAssertEqual(Note(pitch: .c, octave: 4).midiNumber, 60)
        XCTAssertEqual(Note(pitch: .a, octave: 4).midiNumber, 69)
    }

    func testTranspositionWithinSameOctave() {
        let g4 = Note(pitch: .g, octave: 4)
        XCTAssertEqual(g4.transposed(by: 3), Note(pitch: .aSharp, octave: 4))
    }

    func testTranspositionRollsOverToNextOctave() {
        let b4 = Note(pitch: .b, octave: 4)
        XCTAssertEqual(b4.transposed(by: 2), Note(pitch: .cSharp, octave: 5))
    }

    func testTranspositionByZeroIsIdentity() {
        let note = Note(pitch: .e, octave: 4)
        XCTAssertEqual(note.transposed(by: 0), note)
    }
}
