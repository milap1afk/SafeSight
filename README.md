# SafeSight — Non-Visual Awareness of What's Ahead

An accessibility prototype that warns a user about obstacles through **haptics and VoiceOver**
instead of the screen — aimed at helping visually impaired people move through crowded indoor spaces.

---

## The idea

Navigation apps assume you can look at a screen. For someone with a visual impairment in a busy
hallway or cafeteria, that assumption breaks. SafeSight explores giving the *same* awareness through
touch and sound: a closer obstacle means a more urgent buzz and a clearer spoken warning.

## What actually works today (honest status)

- ✅ **Feedback engine** (`ProximityFeedback.swift`) — maps a distance to a zone
  (**Clear / Caution / Danger**), each with its own spoken message, haptic pulse rate, and intensity.
  The logic was verified by running it before wiring up the UI.
- ✅ **Accessibility screen** (`SafeSightView.swift`) — SwiftUI view with:
  - **Real VoiceOver announcements** that speak the moment you cross into a new zone
    (`UIAccessibility.post(.announcement:)`)
  - **Real haptics** via SwiftUI's native `sensoryFeedback` (success / warning / heavy impact)
  - A high-contrast colour block for low-vision users
- ⚠️ **Distance is simulated by a slider** right now — this is deliberate and honest. It stands in
  for a depth sensor so the feedback logic can be built and tested first.

## Roadmap (the honest "not yet")

- [ ] Replace the slider with **real depth from LiDAR / ARKit** (`ARKit` scene depth)
- [ ] Use **Core ML** to name *what* the obstacle is ("person", "door"), not just how far
- [ ] Real-user testing with the accessibility community to tune the zones and phrasing

## Design principle

Everything is built to work **without looking at the screen** — spoken guidance, distinct haptic
patterns, and large high-contrast visuals. The point isn't to bolt accessibility on at the end;
it's the whole interface.

## How it's structured

- `ProximityFeedback.swift` — pure logic (distance → feedback). No UI, so it can be tested alone.
- `SafeSightView.swift` — the SwiftUI screen that turns that feedback into haptics + speech.

## Status
Early prototype. I'm new to Swift and building this to learn iOS accessibility APIs hands-on.
The feedback logic runs today; the UI is written and ready to run in an Xcode iOS project.

*Built by Milap Kothari.*
