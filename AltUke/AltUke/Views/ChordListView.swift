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
        .navigationTitle(tuning.name)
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
                            .font(.subheadline.weight(.medium))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(
                                selectedChordType == type ?
                                    Color.accentColor : Color(UIColor.secondarySystemGroupedBackground)
                            )
                            .foregroundStyle(selectedChordType == type ? .white : .primary)
                            .clipShape(Capsule())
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
                            .font(.headline)
                            .foregroundStyle(.primary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color(UIColor.secondarySystemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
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
