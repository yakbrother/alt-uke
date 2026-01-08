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

This UI layout for AltUke is designed to be immediately intuitive. It prioritizes the current instrument state and makes changing tunings effortless.

The aesthetic relies on clean typography, generous negative space, and standard iOS design patterns (like inset grouped lists) so it feels native and modern.

### The "AltUke" Home Screen Layout

#### 1. The Navigation Bar

- **Title**: A large, bold "AltUke" on the left
- **Trailing Item (The Toggle)**: Instead of burying it in settings, place the High G / Low G toggle right here. It's a switch labeled "Low G." Toggling it instantly updates the visuals below.

#### 2. The Hero Section (Current Tuning Status)

This is the most important visual element. It confirms what the app is currently set to.

- A clean horizontal row of four large circular displays, representing the four strings (4th to 1st)
- Inside each circle is the note name in a large font (e.g., G)
- Below the note name, a smaller subscript number indicating the octave (e.g., G₄ vs G₃). This is the primary visual cue for the Low G toggle.

#### 3. The Tuning Preset List (Free Content)

A clean, rounded rectangular list (Inset Grouped style) displaying the built-in tunings.

- **Header**: A subtle section header like "STANDARD PRESETS"
- **List Items**: Each item is a tappable row
  - **Icon**: A minimalist SF Symbol (e.g., a tuning fork or waveform)
  - **Title**: The tuning name (e.g., "Sawmill Tuning")
  - **Subtitle**: The actual notes (e.g., "G-C-F-G") in gray text
- **Selection State**: The currently active tuning has a subtle checkmark or accent color highlight

#### 4. The Pro Section (The Upsell)

Separated visually from the free list, this is a single, distinct button.

- It should look slightly different—perhaps with a subtle border or a different icon color—to draw the eye
- **Label**: "Create Custom Tuning"
- **Accessory**: A small, classy padlock icon (SF Symbol: `lock.fill`) or a small "PRO" badge on the right side indicating this is a premium feature. Tapping it opens the IAP purchase screen.

### Chord Diagram Component

- Use a custom `Shape` to draw the 4x5 grid
- **Strings**: 4 vertical lines
- **Frets**: 5 horizontal lines
- **Dots**: Solid circles with the note name or finger number inside
- **Header**: Large, clean typography (e.g., "Cmaj7")

### SwiftUI Prototype Code

```swift
import SwiftUI

// Dummy data models for the UI prototype
struct TuningPreset: Identifiable {
    let id = UUID()
    let name: String
    let notes: String
    let icon: String
}

struct AltUkeHomeView: View {
    // State for UI prototyping
    @State private var isLowG: Bool = false
    @State private var selectedTuningId: UUID?

    // Free Presets
    let presets = [
        TuningPreset(name: "Standard", notes: "G-C-E-A", icon: "music.note"),
        TuningPreset(name: "Open C", notes: "G-C-E-G", icon: "waveform"),
        TuningPreset(name: "Sawmill", notes: "G-C-F-G", icon: "mountain.2"),
        TuningPreset(name: "Canadian", notes: "A-D-F#-B", icon: "leaf")
    ]

    var body: some View {
        NavigationStack {
            List {
                // MARK: - Hero Section (Current State)
                Section {
                    VStack(spacing: 20) {
                        HStack(spacing: 15) {
                            // Dynamic String Displays based on Low G toggle
                            StringDisplay(note: "G", octave: isLowG ? 3 : 4)
                            StringDisplay(note: "C", octave: 4)
                            StringDisplay(note: "E", octave: 4)
                            StringDisplay(note: "A", octave: 4)
                        }
                        .padding(.vertical, 10)

                        Text("Current Tuning Notes")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .listRowBackground(Color.clear) // Transparent background for hero
                    .listRowInsets(EdgeInsets())    // Remove default padding
                }

                // MARK: - Free Presets Section
                Section(header: Text("Presets")) {
                    ForEach(presets) { preset in
                        NavigationLink(destination: Text("Chord list for \(preset.name)")) {
                            HStack {
                                Image(systemName: preset.icon)
                                    .font(.system(size: 18, weight: .medium))
                                    .frame(width: 30)
                                    .foregroundStyle(.blue) // Accent color

                                VStack(alignment: .leading) {
                                    Text(preset.name)
                                        .font(.headline)
                                    Text(preset.notes)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                }

                // MARK: - Pro Upgrade Section
                Section {
                    Button(action: {
                        // Trigger IAP flow
                        print("Pro upgrade tapped")
                    }) {
                        HStack {
                            Image(systemName: "slider.horizontal.3")
                                .font(.system(size: 18, weight: .medium))
                                .frame(width: 30)
                                .foregroundStyle(.orange) // Distinct Pro color

                            VStack(alignment: .leading) {
                                Text("Custom Tuning")
                                    .font(.headline)
                                    .foregroundStyle(.primary)
                                Text("Tap to create your own")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            // Lock Icon/Badge
                            HStack(spacing: 4) {
                                Image(systemName: "lock.fill")
                                    .font(.caption2)
                                Text("PRO")
                                    .font(.caption2.weight(.bold))
                            }
                            .padding(6)
                            .background(.thinMaterial)
                            .clipShape(Capsule())
                        }
                    }
                }
            }
            .listStyle(.insetGrouped) // The modern iOS look
            .navigationTitle("AltUke")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Toggle(isOn: $isLowG) {
                        Text("Low G")
                            .fontWeight(.medium)
                    }
                    .toggleStyle(.switch)
                }
            }
        }
    }
}

// Helper view for the circular note display
struct StringDisplay: View {
    let note: String
    let octave: Int

    var body: some View {
        ZStack {
            Circle()
                .fill(Color(UIColor.secondarySystemGroupedBackground))
                .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)

            VStack(spacing: 0) {
                Text(note)
                    .font(.title2.weight(.bold))
                Text("\(octave)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(width: 60, height: 60)
    }
}

#Preview {
    AltUkeHomeView()
        .preferredColorScheme(.light) // Try switching to .dark
}
```
