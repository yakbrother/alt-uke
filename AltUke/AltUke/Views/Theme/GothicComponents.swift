import SwiftUI

// MARK: - View Modifiers

struct GothicCardModifier: ViewModifier {
    var cornerRadius: CGFloat = 14
    var showBorder: Bool = true

    func body(content: Content) -> some View {
        content
            .background(GothicTheme.Colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(GothicTheme.Colors.goldDark.opacity(showBorder ? 0.3 : 0), lineWidth: 1)
            )
            .shadow(
                color: GothicTheme.Colors.goldDark.opacity(0.12),
                radius: 8,
                x: 0,
                y: 4
            )
    }
}

struct GothicBackgroundModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                ZStack {
                    GothicTheme.Gradients.atmosphericBackground
                    GothicTheme.Gradients.purpleGlow
                }
                .ignoresSafeArea()
            )
    }
}

struct GothicToolbarModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .toolbarBackground(GothicTheme.Colors.background.opacity(0.95), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

extension View {
    func gothicCard(cornerRadius: CGFloat = 14, showBorder: Bool = true) -> some View {
        modifier(GothicCardModifier(cornerRadius: cornerRadius, showBorder: showBorder))
    }

    func gothicBackground() -> some View {
        modifier(GothicBackgroundModifier())
    }

    func gothicToolbar() -> some View {
        modifier(GothicToolbarModifier())
    }
}

// MARK: - Decorative Views

struct GothicDivider: View {
    var body: some View {
        HStack(spacing: 8) {
            Rectangle()
                .fill(GothicTheme.Colors.goldDark.opacity(0.3))
                .frame(height: 1)

            Rectangle()
                .fill(GothicTheme.Colors.goldDark.opacity(0.5))
                .frame(width: 6, height: 6)
                .rotationEffect(.degrees(45))

            Rectangle()
                .fill(GothicTheme.Colors.goldDark.opacity(0.3))
                .frame(height: 1)
        }
        .padding(.vertical, 4)
    }
}

struct GothicSectionHeader: View {
    let title: String
    var icon: String?

    var body: some View {
        HStack(spacing: 8) {
            if let icon {
                Image(systemName: icon)
                    .font(.caption)
                    .foregroundStyle(GothicTheme.Colors.goldDark)
            }

            Text(title.uppercased())
                .font(GothicTheme.Typography.caption)
                .tracking(1.5)
                .foregroundStyle(GothicTheme.Colors.goldDark)

            if icon != nil {
                Image(systemName: "diamond.fill")
                    .font(.system(size: 4))
                    .foregroundStyle(GothicTheme.Colors.goldDark.opacity(0.5))
            }
        }
    }
}

struct OrnateFrame: Shape {
    var cornerRadius: CGFloat = 14
    var diamondSize: CGFloat = 5

    func path(in rect: CGRect) -> Path {
        var path = Path()

        path.addRoundedRect(
            in: rect,
            cornerSize: CGSize(width: cornerRadius, height: cornerRadius)
        )

        let corners: [CGPoint] = [
            CGPoint(x: rect.minX + cornerRadius, y: rect.minY + cornerRadius),
            CGPoint(x: rect.maxX - cornerRadius, y: rect.minY + cornerRadius),
            CGPoint(x: rect.maxX - cornerRadius, y: rect.maxY - cornerRadius),
            CGPoint(x: rect.minX + cornerRadius, y: rect.maxY - cornerRadius)
        ]

        for center in corners {
            path.move(to: CGPoint(x: center.x, y: center.y - diamondSize))
            path.addLine(to: CGPoint(x: center.x + diamondSize, y: center.y))
            path.addLine(to: CGPoint(x: center.x, y: center.y + diamondSize))
            path.addLine(to: CGPoint(x: center.x - diamondSize, y: center.y))
            path.closeSubpath()
        }

        return path
    }
}

// MARK: - Previews

#Preview("Gothic Components") {
    VStack(spacing: 24) {
        Text("Gothic Card")
            .font(GothicTheme.Typography.cardTitle)
            .foregroundStyle(GothicTheme.Colors.ivory)
            .padding()
            .frame(maxWidth: .infinity)
            .gothicCard()

        GothicDivider()
            .padding(.horizontal)

        GothicSectionHeader(title: "Presets", icon: "music.note")

        RoundedRectangle(cornerRadius: 14)
            .fill(GothicTheme.Colors.surface)
            .frame(height: 100)
            .overlay(
                OrnateFrame()
                    .stroke(GothicTheme.Colors.goldDark.opacity(0.4), lineWidth: 1.5)
            )
            .padding(.horizontal)
    }
    .padding()
    .gothicBackground()
}
