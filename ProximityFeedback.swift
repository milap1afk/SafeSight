// SafeSight — the "brain": turn a distance-to-obstacle into non-visual feedback.
// Honest scope: today the distance is simulated (a slider / test values).
// Roadmap: replace the input with real LiDAR/ARKit depth. The logic below stays the same.
// Run today with:  swift ProximityFeedback.swift

import Foundation

// Three clear zones the user needs to feel/hear apart.
enum ProximityLevel: String {
    case clear    = "Clear"
    case caution  = "Caution"
    case danger   = "Danger"
}

// One bundle of feedback for a given distance.
struct Feedback {
    let level: ProximityLevel
    let spoken: String        // what VoiceOver announces
    let pulseInterval: Double  // seconds between haptic pulses — smaller = more urgent
    let intensity: Double      // 0...1 haptic strength
}

// The core mapping. Closer obstacle -> more urgent haptics + a clearer warning.
func feedback(forMeters distance: Double) -> Feedback {
    switch distance {
    case ..<1.0:
        return Feedback(level: .danger,
                        spoken: "Stop. Obstacle very close.",
                        pulseInterval: 0.15, intensity: 1.0)
    case 1.0..<3.0:
        return Feedback(level: .caution,
                        spoken: "Caution. Object \(String(format: "%.1f", distance)) meters ahead.",
                        pulseInterval: 0.5, intensity: 0.6)
    default:
        return Feedback(level: .clear,
                        spoken: "Path clear.",
                        pulseInterval: 1.5, intensity: 0.2)
    }
}
