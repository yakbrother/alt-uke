import SwiftUI

struct StringDisplay: View {
    let note: Note

    var body: some View {
        ZStack {
            Circle()
                .fill(Color(UIColor.secondarySystemGroupedBackground))
                .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)

            VStack(spacing: 0) {
                Text(note.pitch.displayName)
                    .font(.title2.weight(.bold))

                Text("\(note.octave)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(width: 60, height: 60)
    }
}

#Preview {
    HStack {
        StringDisplay(note: Note(pitch: .g, octave: 4))
        StringDisplay(note: Note(pitch: .c, octave: 4))
        StringDisplay(note: Note(pitch: .e, octave: 4))
        StringDisplay(note: Note(pitch: .a, octave: 4))
    }
    .padding()
}
