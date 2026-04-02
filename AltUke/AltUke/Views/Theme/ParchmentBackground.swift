import SwiftUI

struct ParchmentView<Content: View>: View {
    var cornerRadius: CGFloat = 14
    var showBorder: Bool = true
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .background(
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(GothicTheme.Colors.parchmentDark)

                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(GothicTheme.Gradients.parchmentAging)

                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(
                            RadialGradient(
                                colors: [
                                    Color.white.opacity(0.03),
                                    Color.clear
                                ],
                                center: .center,
                                startRadius: 0,
                                endRadius: 200
                            )
                        )
                }
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(GothicTheme.Colors.goldDark.opacity(showBorder ? 0.35 : 0), lineWidth: 1.5)
            )
            .shadow(
                color: Color.black.opacity(0.25),
                radius: 6,
                x: 0,
                y: 3
            )
    }
}

#Preview("Parchment") {
    ParchmentView {
        Text("Chord Diagram Area")
            .font(GothicTheme.Typography.chordName)
            .foregroundStyle(GothicTheme.Colors.ivory)
            .padding(40)
            .frame(maxWidth: .infinity)
    }
    .padding()
    .gothicBackground()
}
