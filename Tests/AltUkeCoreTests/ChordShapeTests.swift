import XCTest
@testable import AltUkeCore

final class ChordShapeTests: XCTestCase {
    private let chord = Chord(root: .c, type: .major)

    func testFretSpanIgnoresOpenStrings() {
        let shape = ChordShape(frets: [0, 2, 0, 5], chord: chord)
        XCTAssertEqual(shape.fretSpan, 3)
        XCTAssertEqual(shape.minFret, 2)
        XCTAssertEqual(shape.maxFret, 5)
    }

    func testFretSpanIsZeroWhenAllOpen() {
        let shape = ChordShape(frets: [0, 0, 0, 0], chord: chord)
        XCTAssertEqual(shape.fretSpan, 0)
        XCTAssertEqual(shape.openStringCount, 4)
    }

    func testIsAtNutRequiresLowFrets() {
        XCTAssertTrue(ChordShape(frets: [0, 0, 0, 0], chord: chord).isAtNut)
        XCTAssertTrue(ChordShape(frets: [1, 1, 1, 1], chord: chord).isAtNut)
        XCTAssertFalse(ChordShape(frets: [0, 2, 0, 5], chord: chord).isAtNut)
    }

    func testStartFretFallsBackToMinFretWhenNotAtNut() {
        let shape = ChordShape(frets: [0, 2, 0, 5], chord: chord)
        XCTAssertEqual(shape.startFret, 2)
    }

    func testBarreInfoDetectsContiguousSameFretStrings() {
        let shape = ChordShape(frets: [1, 1, 1, 1], chord: chord)
        let barre = shape.barreInfo
        XCTAssertEqual(barre?.fret, 1)
        XCTAssertEqual(barre?.startString, 0)
        XCTAssertEqual(barre?.endString, 3)
    }

    func testBarreInfoIsNilWithoutRepeatedFret() {
        let shape = ChordShape(frets: [0, 2, 0, 5], chord: chord)
        XCTAssertNil(shape.barreInfo)
    }

    func testPlayabilityFavorsOpenStringsAndBarres() {
        let allOpen = ChordShape(frets: [0, 0, 0, 0], chord: chord)
        let barre = ChordShape(frets: [1, 1, 1, 1], chord: chord)
        let stretched = ChordShape(frets: [0, 2, 0, 5], chord: chord)

        XCTAssertGreaterThan(allOpen.playabilityScore, barre.playabilityScore)
        XCTAssertGreaterThan(barre.playabilityScore, stretched.playabilityScore)
    }

    func testDisplayFretUsesOForOpenStrings() {
        let shape = ChordShape(frets: [0, 3, 0, 5], chord: chord)
        XCTAssertEqual(shape.displayFret(for: 0), "O")
        XCTAssertEqual(shape.displayFret(for: 1), "3")
    }
}
