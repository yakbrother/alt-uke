import SwiftUI

struct ChordDiagramView: View {
    let shape: ChordShape
    let tuning: Tuning
    let isLowG: Bool

    private let stringCount = 4
    private let fretCount = 5
    private let stringSpacing: CGFloat = 30
    private let fretSpacing: CGFloat = 40

    private var width: CGFloat {
        CGFloat(stringCount - 1) * stringSpacing
    }

    private var height: CGFloat {
        CGFloat(fretCount) * fretSpacing
    }

    var body: some View {
        VStack(spacing: 12) {
            Text(shape.chord.displayName)
                .font(.title.weight(.bold))

            ZStack {
                fretboard
                fingerPositions
            }
            .frame(width: width + 40, height: height + 60)

            if !shape.isAtNut {
                Text("Fret \(shape.startFret)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
    }

    private var fretboard: some View {
        Canvas { context, size in
            let leftPadding: CGFloat = 20
            let topPadding: CGFloat = 30

            if shape.isAtNut {
                var nutPath = Path()
                nutPath.move(to: CGPoint(x: leftPadding, y: topPadding))
                nutPath.addLine(to: CGPoint(x: leftPadding + width, y: topPadding))
                context.stroke(nutPath, with: .color(.primary), lineWidth: 4)
            }

            for fret in 0...fretCount {
                var path = Path()
                let y = topPadding + CGFloat(fret) * fretSpacing
                path.move(to: CGPoint(x: leftPadding, y: y))
                path.addLine(to: CGPoint(x: leftPadding + width, y: y))
                context.stroke(path, with: .color(.gray), lineWidth: 1)
            }

            for string in 0..<stringCount {
                var path = Path()
                let x = leftPadding + CGFloat(string) * stringSpacing
                path.move(to: CGPoint(x: x, y: topPadding))
                path.addLine(to: CGPoint(x: x, y: topPadding + height))
                context.stroke(path, with: .color(.gray), lineWidth: 1)
            }
        }
    }

    private var fingerPositions: some View {
        let leftPadding: CGFloat = 20
        let topPadding: CGFloat = 30

        return ZStack {
            ForEach(0..<stringCount, id: \.self) { stringIndex in
                let fret = shape.frets[stringIndex]
                let x = leftPadding + CGFloat(stringIndex) * stringSpacing
                let displayFret = shape.isAtNut ? fret : fret - shape.startFret + 1

                if fret == 0 {
                    Circle()
                        .stroke(Color.primary, lineWidth: 2)
                        .frame(width: 20, height: 20)
                        .position(x: x, y: topPadding - 15)
                } else {
                    let y = topPadding + (CGFloat(displayFret) - 0.5) * fretSpacing

                    ZStack {
                        Circle()
                            .fill(Color.accentColor)
                            .frame(width: 24, height: 24)

                        let note = tuning.noteAt(string: stringIndex, fret: fret, isLowG: isLowG)
                        Text(note.pitch.displayName)
                            .font(.caption2.weight(.bold))
                            .foregroundStyle(.white)
                    }
                    .position(x: x, y: y)
                }
            }
        }
    }
}

#Preview {
    let chord = Chord(root: .c, type: .major)
    let shape = ChordShape(frets: [0, 0, 0, 3], chord: chord)

    ChordDiagramView(
        shape: shape,
        tuning: BuiltInTunings.standard,
        isLowG: false
    )
}
