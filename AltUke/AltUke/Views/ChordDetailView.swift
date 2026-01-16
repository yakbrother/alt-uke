import SwiftUI

struct ChordDetailView: View {
    @Environment(TuningManager.self) private var tuningManager
    let chord: Chord
    let tuning: Tuning

    @State private var shapes: [ChordShape] = []
    @State private var selectedIndex = 0

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                if shapes.isEmpty {
                    noShapesView
                } else {
                    diagramSection

                    variationPicker

                    chordInfoSection
                }
            }
            .padding()
        }
        .navigationTitle(chord.displayName)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            generateShapes()
        }
    }

    private var noShapesView: some View {
        VStack(spacing: 12) {
            Image(systemName: "questionmark.circle")
                .font(.largeTitle)
                .foregroundStyle(.secondary)

            Text("No playable shapes found")
                .font(.headline)

            Text("This chord may not be playable in this tuning within the first 5 frets.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(.vertical, 40)
    }

    private var diagramSection: some View {
        TabView(selection: $selectedIndex) {
            ForEach(Array(shapes.enumerated()), id: \.offset) { index, shape in
                ChordDiagramView(
                    shape: shape,
                    tuning: tuning,
                    isLowG: tuningManager.isLowG
                )
                .tag(index)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .frame(height: 320)
    }

    private var variationPicker: some View {
        HStack(spacing: 8) {
            ForEach(0..<min(shapes.count, 5), id: \.self) { index in
                Button {
                    selectedIndex = index
                } label: {
                    Circle()
                        .fill(selectedIndex == index ? Color.accentColor : Color.gray.opacity(0.3))
                        .frame(width: 10, height: 10)
                }
            }

            if shapes.count > 5 {
                Text("+\(shapes.count - 5)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var chordInfoSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Chord Tones")
                .font(.headline)

            HStack(spacing: 12) {
                ForEach(chord.chordTones, id: \.self) { pitch in
                    Text(pitch.displayName)
                        .font(.subheadline.weight(.medium))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color(UIColor.secondarySystemGroupedBackground))
                        .clipShape(Capsule())
                }
            }

            if !shapes.isEmpty {
                let shape = shapes[selectedIndex]

                Divider()
                    .padding(.vertical, 8)

                HStack {
                    InfoItem(label: "Frets", value: shape.frets.map(String.init).joined(separator: "-"))
                    Spacer()
                    InfoItem(label: "Span", value: "\(shape.fretSpan)")
                    Spacer()
                    InfoItem(label: "Open", value: "\(shape.openStringCount)")
                }
            }
        }
        .padding()
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private func generateShapes() {
        shapes = ChordEngine.generateShapes(
            for: chord,
            tuning: tuning,
            isLowG: tuningManager.isLowG
        )
        selectedIndex = 0
    }
}

struct InfoItem: View {
    let label: String
    let value: String

    var body: some View {
        VStack(spacing: 4) {
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(value)
                .font(.subheadline.weight(.medium))
        }
    }
}

#Preview {
    NavigationStack {
        ChordDetailView(
            chord: Chord(root: .c, type: .major),
            tuning: BuiltInTunings.standard
        )
    }
    .environment(TuningManager())
}
