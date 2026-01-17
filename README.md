# AltUke

A minimalist ukulele chord reference app for iOS and iPadOS.

![iOS 17.0+](https://img.shields.io/badge/iOS-17.0+-blue.svg)
![SwiftUI](https://img.shields.io/badge/SwiftUI-5.0-orange.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

## Features

### Free Features
- **4 Built-in Tunings**: Standard (G-C-E-A), Open C (G-C-E-G), Sawmill (G-C-F-G), and Canadian (A-D-F#-B)
- **High G / Low G Toggle**: Switch between re-entrant and linear tuning with real-time UI updates
- **8 Chord Types**: Major, minor, 7, maj7, m7, dim, aug, sus4
- **12 Root Notes**: Full chromatic scale support
- **Custom Chord Diagrams**: Vector-based fretboard rendering using SwiftUI Shape

### Pro Features (IAP)
- **Custom Tunings**: Create and save your own tuning configurations
- **Algorithmic Chord Generation**: Chords calculated on-the-fly for any tuning

## Screenshots

The app features a clean, native iOS design with:
- Hero section displaying current tuning with circular note indicators
- Inset grouped list for tuning presets
- Swipeable chord diagram variations
- Chord type picker with horizontal scroll

## Architecture

Built with **MVVM** architecture using SwiftUI and the `@Observable` macro:

```
AltUke/
├── Models/
│   ├── Pitch.swift          # 12-tone chromatic enum
│   ├── Note.swift           # Pitch + octave
│   ├── Tuning.swift         # 4-string configuration
│   ├── Chord.swift          # Root + chord type
│   └── ChordShape.swift     # Fret positions + playability
├── ViewModels/
│   ├── TuningManager.swift  # App state (tuning, isLowG, isPro)
│   ├── ChordEngine.swift    # Brute-force chord generator
│   └── StoreManager.swift   # StoreKit 2 integration
├── Views/
│   ├── HomeView.swift       # Main screen
│   ├── ChordListView.swift  # Chord grid by root note
│   ├── ChordDetailView.swift# Diagram + variations
│   ├── ChordDiagramView.swift# Custom Shape renderer
│   └── ...
└── Data/
    └── BuiltInTunings.swift # Static tuning definitions
```

## Chord Generation Algorithm

The `ChordEngine` uses a brute-force approach with intelligent filtering:

1. **Generate Combinations**: For each string, find all frets (0-5) producing chord tones
2. **Filter by Fret Span**: Discard shapes where `max(fret) - min(non-zero fret) > 4`
3. **Validate Completeness**: Ensure all chord tones are present
4. **Sort by Playability**: Prioritize open strings and barre-friendly shapes

## Requirements

- iOS 17.0+ / iPadOS 17.0+
- Xcode 15.0+
- Swift 5.9+

## Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yakbrother/alt-uke.git
   ```

2. Open the project in Xcode:
   ```bash
   open alt-uke/AltUke/AltUke.xcodeproj
   ```

3. Select your target device/simulator and build (⌘B)

## Usage

1. **Select a Tuning**: Tap any preset from the list to view its chords
2. **Toggle Low G**: Use the switch in the navigation bar to change the 4th string octave
3. **Browse Chords**: Select a chord type, then tap any root note
4. **View Variations**: Swipe through different fingering options on the detail screen

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is available under the MIT License. See the LICENSE file for more info.

## Acknowledgments

- Built with SwiftUI and StoreKit 2
- Chord theory based on standard Western music intervals
