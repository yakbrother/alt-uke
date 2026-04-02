import SwiftUI

struct ChordListView: View {
    @Environment(TuningManager.self) private var tuningManager
    let tuning: Tuning

    @State private var selectedChordType: ChordType = .major

    private let columns = [
        GridItem(.adaptive(minimum: 70), spacing: 12)
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                chordTypePicker

                chordGrid
            }
            .padding()
        }
        .gothicBackground()
        .navigationTitle(tuning.name)
        .gothicToolbar()
        .onAppear {
            tuningManager.selectTuning(tuning)
        }
    }

    private var chordTypePicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(ChordType.allCases) { type in
                    Button {
                        selectedChordType = type
                    } label: {
                        Text(type.rawValue)
                            .font(GothicTheme.Typography.label)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(
                                selectedChordType == type ?
                                    GothicTheme.Colors.gold : GothicTheme.Colors.surface
                            )
                            .foregroundStyle(
                                selectedChordType == type ?
                                    GothicTheme.Colors.background : GothicTheme.Colors.ivory
                            )
                            .clipShape(Capsule())
                            .overlay(
                                Capsule()
                                    .stroke(
                                        GothicTheme.Colors.goldDark.opacity(selectedChordType == type ? 0 : 0.3),
                                        lineWidth: 0.5
                                    )
                            )
                    }
                }
            }
        }
    }

    private var chordGrid: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(Pitch.allCases, id: \.self) { root in
                let chord = Chord(root: root, type: selectedChordType)

                NavigationLink(destination: ChordDetailView(chord: chord, tuning: tuning)) {
                    VStack(spacing: 4) {
                        Text(chord.displayName)
                            .font(.system(.headline, design: .serif))
                            .foregroundStyle(GothicTheme.Colors.ivory)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(GothicTheme.Colors.surface)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(GothicTheme.Colors.goldDark.opacity(0.2), lineWidth: 0.5)
                    )
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        ChordListView(tuning: BuiltInTunings.standard)
    }
    .environment(TuningManager())
}
