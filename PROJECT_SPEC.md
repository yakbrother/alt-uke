# Project Spec: UkeTune (SwiftUI iOS/iPadOS)

## 1. Core Objective

A minimalist ukulele chord reference app.

- **Free**: Access to Standard, Open C, Sawmill, and Canadian tunings with static chord lists.
- **Pro**: User-defined custom tunings with an automatic chord generation engine.
- **Toggle**: Global High G (Re-entrant) vs. Low G (Linear) switch.

## 2. Technical Stack

- **Framework**: SwiftUI (Declarative UI)
- **Architecture**: MVVM (Model-View-ViewModel)
- **Persistence**: UserDefaults for settings; SwiftData or JSON for saved custom tunings
- **Monetization**: StoreKit 2 (One-time IAP)

## 3. Data Models

### Pitch and Octave

```swift
enum Pitch: Int, CaseIterable {
    case c = 0, cSharp, d, dSharp, e, f, fSharp, g, gSharp, a, aSharp, b
}

struct Note {
    let pitch: Pitch
    let octave: Int // e.g., 4 for High G (G4), 3 for Low G (G3)
}
```

### Tuning Configuration

Define the base notes for the 4 strings (Strings 4, 3, 2, 1).

| Tuning    | Strings       |
|-----------|---------------|
| Standard  | G-C-E-A       |
| Open C    | G-C-E-G       |
| Sawmill   | G-C-F-G       |
| Canadian  | A-D-F#-B      |

### High G vs. Low G Implementation

The app should use a global boolean `isLowG`.

- If `false`: String 4 = Pitch + Octave 4
- If `true`: String 4 = Pitch + Octave 3

## 4. Logic: Chord Generation Engine (Pro Feature)

To generate chords for any tuning (e.g., a user-inputted F-A-D-G), the app must not use a database but an algorithm:

### Define Target Chord
Example: C Major = C, E, G

### Generate All Combinations

For each string, find every fret (0 to 5) that produces a note in the C Major triad.

Example: String 3 (C) → Fret 0 (C), Fret 4 (E)

### Filtering (The "Minimal" Logic)

1. **Max Fret Span**: Discard any shape where `max(fret) - min(non-zero fret) > 4`
2. **Completeness**: The shape must contain at least one of every note in the triad
3. **Playability**: Prioritize shapes with open strings or easy barres (multiple strings on the same fret)

## 5. UI/UX Design (Minimalist)

### Chord Diagram Component

- Use a custom `Shape` to draw the 4x5 grid
- **Strings**: 4 vertical lines
- **Frets**: 5 horizontal lines
- **Dots**: Solid circles with the note name or finger number inside
- **Header**: Large, clean typography (e.g., "Cmaj7")

### Tuning Switcher

- A simple horizontal `ScrollView` or `Picker` at the top
- **Toggle Component**: A clean toggle for "Low G Mode" that updates the diagrams in real-time
