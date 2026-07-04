// SafeSightView.swift — the accessibility screen.
// Real VoiceOver announcements + real haptics. Distance is simulated by a slider
// for now; the honest roadmap is to feed it LiDAR/ARKit depth instead.
// Needs an Xcode iOS project to run (same as FinLit).

import SwiftUI
import UIKit   // for VoiceOver announcements

struct SafeSightView: View {
    // Simulated sensor input. Real version: LiDAR/ARKit depth in metres.
    @State private var distance: Double = 5.0

    // The brain (from ProximityFeedback.swift) decides the feedback.
    var fb: Feedback { feedback(forMeters: distance) }

    // High-contrast colour per zone — helps low-vision users too.
    var color: Color {
        switch fb.level {
        case .clear:   return .green
        case .caution: return .orange
        case .danger:  return .red
        }
    }

    var body: some View {
        VStack(spacing: 24) {
            Text("SafeSight").font(.largeTitle).bold()
            Text("Non-visual awareness of what's ahead")
                .font(.subheadline).foregroundStyle(.secondary)

            // A big, bold status block — readable and spoken.
            VStack(spacing: 8) {
                Text(fb.level.rawValue)
                    .font(.system(size: 44, weight: .heavy))
                Text(fb.spoken)
                    .font(.title3)
                    .multilineTextAlignment(.center)
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 220)
            .padding()
            .background(color)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            // VoiceOver treats this as one element and reads the guidance.
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(fb.spoken)

            // The simulated sensor. This is the part LiDAR replaces later.
            VStack(alignment: .leading, spacing: 4) {
                Text("Distance to obstacle: \(String(format: "%.1f", distance)) m")
                    .font(.subheadline)
                Slider(value: $distance, in: 0...6, step: 0.1)
                    .accessibilityLabel("Simulated distance to obstacle")
                    .accessibilityValue("\(String(format: "%.1f", distance)) meters")
            }

            Spacer()
        }
        .padding()
        // REAL haptics: the buzz changes as you cross into a new zone.
        .sensoryFeedback(trigger: fb.level) { _, level in
            switch level {
            case .clear:   return .success
            case .caution: return .warning
            case .danger:  return .impact(weight: .heavy)
            }
        }
        // REAL VoiceOver: speak the new guidance the instant the zone changes.
        .onChange(of: fb.level) { _, _ in
            UIAccessibility.post(notification: .announcement, argument: fb.spoken)
        }
    }
}

#Preview {
    SafeSightView()
}
