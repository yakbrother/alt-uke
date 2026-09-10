import SwiftUI

struct StringDisplay: View {
    let note: Note

    var body: some View {
        ZStack {
            Circle()
                .fill(GothicTheme.Colors.surface)

            Circle()
                .stroke(GothicTheme.Colors.goldDark.opacity(0.5), lineWidth: 1)

            VStack(spacing: 0) {
                Text(note.pitch.displayName)
                    .font(.system(.title2, design: .serif).weight(.bold))
                    .foregroundStyle(GothicTheme.Colors.ivory)

                Text("\(note.octave)")
                    .font(.caption2)
                    .foregroundStyle(GothicTheme.Colors.ivorySecondary)
            }
        }
        .frame(width: 60, height: 60)
        .shadow(color: GothicTheme.Colors.gold.opacity(0.15), radius: 6, x: 0, y: 2)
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
    .gothicBackground()
}
