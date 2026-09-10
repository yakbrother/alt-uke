import Foundation

struct ChordShape: Identifiable, Equatable, Hashable {
    let frets: [Int]
    let chord: Chord

    var id: String {
        frets.map(String.init).joined(separator: ",") + "-" + chord.id
    }

    var minFret: Int {
        let nonZeroFrets = frets.filter { $0 > 0 }
        return nonZeroFrets.min() ?? 0
    }

    var maxFret: Int {
        frets.max() ?? 0
    }

    var fretSpan: Int {
        let nonZeroFrets = frets.filter { $0 > 0 }
        guard let min = nonZeroFrets.min(), let max = nonZeroFrets.max() else {
            return 0
        }
        return max - min
    }

    var isAtNut: Bool {
        minFret <= 1 && maxFret <= 4
    }

    var startFret: Int {
        isAtNut ? 1 : minFret
    }

    var openStringCount: Int {
        frets.filter { $0 == 0 }.count
    }

    var barreInfo: BarreInfo? {
        let fretCounts = Dictionary(grouping: frets.enumerated().filter { $0.element > 0 }) { $0.element }
        for (fret, positions) in fretCounts where positions.count >= 2 {
            let stringIndices = positions.map { $0.offset }
            if let first = stringIndices.min(), let last = stringIndices.max() {
                let isContiguous = (first...last).allSatisfy { idx in
                    frets[idx] >= fret
                }
                if isContiguous {
                    return BarreInfo(fret: fret, startString: first, endString: last)
                }
            }
        }
        return nil
    }

    var playabilityScore: Int {
        var score = 0
        score += openStringCount * 10
        score -= fretSpan * 5
        if barreInfo != nil {
            score -= 3
        }
        score -= maxFret
        return score
    }
}

struct BarreInfo: Equatable, Hashable {
    let fret: Int
    let startString: Int
    let endString: Int
}
