import SwiftUI

enum GothicTheme {

    // MARK: - Colors

    enum Colors {
        static let background = Color(red: 0.10, green: 0.08, blue: 0.13)
        static let backgroundSecondary = Color(red: 0.15, green: 0.13, blue: 0.19)
        static let surface = Color(red: 0.18, green: 0.16, blue: 0.22)
        static let surfaceElevated = Color(red: 0.22, green: 0.20, blue: 0.27)

        static let parchment = Color(red: 0.96, green: 0.90, blue: 0.78)
        static let parchmentDark = Color(red: 0.24, green: 0.21, blue: 0.16)
        static let parchmentText = Color(red: 0.29, green: 0.22, blue: 0.16)

        static let gold = Color(red: 0.83, green: 0.65, blue: 0.28)
        static let goldLight = Color(red: 0.91, green: 0.78, blue: 0.46)
        static let goldDark = Color(red: 0.72, green: 0.53, blue: 0.18)

        static let deepPurple = Color(red: 0.42, green: 0.25, blue: 0.63)
        static let deepPurpleLight = Color(red: 0.55, green: 0.37, blue: 0.75)

        static let bloodRed = Color(red: 0.55, green: 0.13, blue: 0.32)

        static let ivory = Color(red: 0.94, green: 0.90, blue: 0.83)
        static let ivorySecondary = Color(red: 0.66, green: 0.60, blue: 0.50)

        static let fretboardBrown = Color(red: 0.36, green: 0.29, blue: 0.23)
        static let stringGold = Color(red: 0.78, green: 0.66, blue: 0.31)
        static let nutBone = Color(red: 0.91, green: 0.86, blue: 0.78)
    }

    // MARK: - Typography

    enum Typography {
        static let appTitle: Font = .system(.largeTitle, design: .serif).weight(.black)
        static let sectionHeader: Font = .system(.headline, design: .serif).weight(.heavy)
        static let cardTitle: Font = .system(.title2, design: .serif).weight(.bold)
        static let chordName: Font = .system(.title, design: .serif).weight(.bold)
        static let body: Font = .system(.body, design: .default).weight(.regular)
        static let label: Font = .system(.subheadline, design: .serif).weight(.semibold)
        static let caption: Font = .system(.caption, design: .default).weight(.medium)
        static let fretLabel: Font = .system(.caption2, design: .serif).weight(.bold)
    }

    // MARK: - Gradients

    enum Gradients {
        static var atmosphericBackground: LinearGradient {
            LinearGradient(
                colors: [
                    Colors.background,
                    Color(red: 0.12, green: 0.08, blue: 0.16),
                    Colors.background
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }

        static var parchmentAging: LinearGradient {
            LinearGradient(
                colors: [
                    Color.brown.opacity(0.0),
                    Color.brown.opacity(0.08)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }

        static var goldShimmer: LinearGradient {
            LinearGradient(
                colors: [Colors.goldDark, Colors.gold, Colors.goldLight, Colors.gold, Colors.goldDark],
                startPoint: .leading,
                endPoint: .trailing
            )
        }

        static var goldButton: LinearGradient {
            LinearGradient(
                colors: [Colors.goldDark, Colors.gold],
                startPoint: .leading,
                endPoint: .trailing
            )
        }

        static var purpleGlow: RadialGradient {
            RadialGradient(
                colors: [Colors.deepPurple.opacity(0.15), .clear],
                center: .top,
                startRadius: 0,
                endRadius: 400
            )
        }
    }

    // MARK: - Shadows

    enum Shadows {
        static func card(_ color: Color = Colors.goldDark.opacity(0.15)) -> (color: Color, radius: CGFloat, x: CGFloat, y: CGFloat) {
            (color: color, radius: 8, x: 0, y: 4)
        }

        static func glow(_ color: Color = Colors.gold.opacity(0.2)) -> (color: Color, radius: CGFloat, x: CGFloat, y: CGFloat) {
            (color: color, radius: 12, x: 0, y: 0)
        }

        static func subtle() -> (color: Color, radius: CGFloat, x: CGFloat, y: CGFloat) {
            (color: Color.black.opacity(0.3), radius: 4, x: 0, y: 2)
        }
    }
}
