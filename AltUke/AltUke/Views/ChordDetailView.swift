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
        .gothicBackground()
        .navigationTitle(chord.displayName)
        .navigationBarTitleDisplayMode(.inline)
        .gothicToolbar()
        .onAppear {
            generateShapes()
        }
        .onChange(of: tuningManager.isLowG) {
            generateShapes()
        }
    }

    private var noShapesView: some View {
        VStack(spacing: 12) {
            Image(systemName: "questionmark.circle")
                .font(.largeTitle)
                .foregroundStyle(GothicTheme.Colors.ivorySecondary)

            Text("No playable shapes found")
                .font(GothicTheme.Typography.sectionHeader)
                .foregroundStyle(GothicTheme.Colors.ivory)

            Text("This chord may not be playable in this tuning within the first 5 frets.")
                .font(.subheadline)
                .foregroundStyle(GothicTheme.Colors.ivorySecondary)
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
                        .fill(selectedIndex == index ? GothicTheme.Colors.gold : GothicTheme.Colors.ivorySecondary.opacity(0.3))
                        .frame(width: 10, height: 10)
                }
            }

            if shapes.count > 5 {
                Text("+\(shapes.count - 5)")
                    .font(GothicTheme.Typography.caption)
                    .foregroundStyle(GothicTheme.Colors.ivorySecondary)
            }
        }
    }

    private var chordInfoSection: some View {
        let safeIndex = min(selectedIndex, shapes.count - 1)

        return VStack(alignment: .leading, spacing: 12) {
            Text("Chord Tones")
                .font(GothicTheme.Typography.sectionHeader)
                .foregroundStyle(GothicTheme.Colors.ivory)

            HStack(spacing: 12) {
                ForEach(chord.chordTones, id: \.self) { pitch in
                    Text(pitch.displayName)
                        .font(GothicTheme.Typography.label)
                        .foregroundStyle(GothicTheme.Colors.gold)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(GothicTheme.Colors.surfaceElevated)
                        .clipShape(Capsule())
                        .overlay(
                            Capsule()
                                .stroke(GothicTheme.Colors.goldDark.opacity(0.3), lineWidth: 0.5)
                        )
                }
            }

            if !shapes.isEmpty {
                let shape = shapes[safeIndex]

                GothicDivider()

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
        .gothicCard()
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
                .font(GothicTheme.Typography.caption)
                .foregroundStyle(GothicTheme.Colors.ivorySecondary)

            Text(value)
                .font(GothicTheme.Typography.label)
                .foregroundStyle(GothicTheme.Colors.ivory)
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
