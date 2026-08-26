import XCTest
@testable import AltUkeCore

final class TuningTests: XCTestCase {
    func testStandardTuningHighG() {
        let notes = BuiltInTunings.standard.notes(isLowG: false)
        XCTAssertEqual(notes, [
            Note(pitch: .g, octave: 4),
            Note(pitch: .c, octave: 4),
            Note(pitch: .e, octave: 4),
            Note(pitch: .a, octave: 4),
        ])
    }

    func testStandardTuningLowG() {
        let notes = BuiltInTunings.standard.notes(isLowG: true)
        XCTAssertEqual(notes, [
            Note(pitch: .g, octave: 3),
            Note(pitch: .c, octave: 4),
            Note(pitch: .e, octave: 4),
            Note(pitch: .a, octave: 4),
        ])
    }

    func testOnlyFirstStringOctaveChangesWithLowG() {
        for tuning in BuiltInTunings.all {
            let highG = tuning.notes(isLowG: false)
            let lowG = tuning.notes(isLowG: true)

            XCTAssertEqual(highG[0].octave, 4)
            XCTAssertEqual(lowG[0].octave, 3)

            for index in 1..<highG.count {
                XCTAssertEqual(highG[index], lowG[index], "String \(index) should not change with the Low G toggle")
            }
        }
    }

    func testNotesString() {
        XCTAssertEqual(BuiltInTunings.standard.notesString, "G-C-E-A")
        XCTAssertEqual(BuiltInTunings.canadian.notesString, "A-D-F#-B")
    }

    func testNoteAtAppliesFretOffset() {
        let note = BuiltInTunings.standard.noteAt(string: 1, fret: 4, isLowG: false)
        XCTAssertEqual(note, Note(pitch: .e, octave: 4))
    }
}
