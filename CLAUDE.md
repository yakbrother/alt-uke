# CLAUDE.md - Project Guidelines

## Build & Run
- Target: iOS 17.0+ / iPadOS 17.0+
- Commands: `xcodebuild`, `swift build`

## Code Style
- Use SwiftUI for all views.
- Prefer `private` state variables where possible.
- Use `Group` and `Section` for organized list views.
- Graphics: Use `Path` or `Shape` for chord diagrams; avoid static assets (PNG/SVG).

## Logic Guidelines
- High G / Low G: Handle this via a `TuningManager` environment object.
- Chord Engine: Use a brute-force search with a maximum fret depth of 5 for performance.
- Triad Logic: Chords are defined as arrays of semitone offsets from root (e.g., Major = [0, 4, 7]).

## IAP Implementation
- Use StoreKit 2 `Product.products(for:)`.
- Feature gate the `CustomTuningView` and `AutoGenerator` behind an `isPro` boolean.
