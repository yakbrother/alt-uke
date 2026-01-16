import Foundation

enum BuiltInTunings {
    static let standard = Tuning(
        id: UUID(uuidString: "00000000-0000-0000-0000-000000000001")!,
        name: "Standard",
        icon: "music.note",
        strings: [.g, .c, .e, .a]
    )

    static let openC = Tuning(
        id: UUID(uuidString: "00000000-0000-0000-0000-000000000002")!,
        name: "Open C",
        icon: "waveform",
        strings: [.g, .c, .e, .g]
    )

    static let sawmill = Tuning(
        id: UUID(uuidString: "00000000-0000-0000-0000-000000000003")!,
        name: "Sawmill",
        icon: "mountain.2",
        strings: [.g, .c, .f, .g]
    )

    static let canadian = Tuning(
        id: UUID(uuidString: "00000000-0000-0000-0000-000000000004")!,
        name: "Canadian",
        icon: "leaf",
        strings: [.a, .d, .fSharp, .b]
    )

    static let all: [Tuning] = [standard, openC, sawmill, canadian]
}
