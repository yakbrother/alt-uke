import XCTest
@testable import AltUkeCore

final class PitchTests: XCTestCase {
    func testTranspositionWithinOctave() {
        XCTAssertEqual(Pitch.c.transposed(by: 4), .e)
        XCTAssertEqual(Pitch.g.transposed(by: 7), .d)
    }

    func testTranspositionWrapsForwardAcrossOctave() {
        XCTAssertEqual(Pitch.b.transposed(by: 1), .c)
        XCTAssertEqual(Pitch.a.transposed(by: 5), .d)
    }

    func testTranspositionWrapsBackwardForNegativeSemitones() {
        XCTAssertEqual(Pitch.c.transposed(by: -1), .b)
        XCTAssertEqual(Pitch.c.transposed(by: -12), .c)
    }

    func testDisplayNameAndFlatNameCoverAllCases() {
        for pitch in Pitch.allCases {
            XCTAssertFalse(pitch.displayName.isEmpty)
            XCTAssertFalse(pitch.flatName.isEmpty)
        }
    }
}
