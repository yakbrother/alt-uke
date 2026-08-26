// swift-tools-version:5.9
import PackageDescription

// This package does not build the AltUke app. It exposes the app's
// pure Foundation-only logic layer (models + chord engine) by pointing
// directly at the existing source files under AltUke/AltUke, so that
// layer can be exercised with `swift test` without requiring Xcode or
// a simulator. It is not referenced by AltUke.xcodeproj.
let package = Package(
    name: "AltUkeCore",
    platforms: [
        .iOS(.v17),
        .macOS(.v13),
    ],
    products: [
        .library(name: "AltUkeCore", targets: ["AltUkeCore"])
    ],
    targets: [
        .target(
            name: "AltUkeCore",
            path: "AltUke/AltUke",
            sources: [
                "Models/Pitch.swift",
                "Models/Note.swift",
                "Models/Tuning.swift",
                "Models/Chord.swift",
                "Models/ChordShape.swift",
                "ViewModels/ChordEngine.swift",
                "Data/BuiltInTunings.swift",
            ]
        ),
        .testTarget(
            name: "AltUkeCoreTests",
            dependencies: ["AltUkeCore"],
            path: "Tests/AltUkeCoreTests"
        ),
    ]
)
