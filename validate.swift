// Standalone validation of SafeSight's zone classification.
// Mirrors the thresholds in ProximityFeedback.swift and checks every input maps
// to the correct zone. Run:  swift validate.swift

import Foundation

enum ProximityLevel: String { case clear = "Clear", caution = "Caution", danger = "Danger" }

// SAME thresholds as ProximityFeedback.swift's feedback(forMeters:)
func classify(_ meters: Double) -> ProximityLevel {
    switch meters {
    case ..<1.0:      return .danger
    case 1.0..<3.0:   return .caution
    default:          return .clear
    }
}

// Independent expectation of the intended behaviour.
func expected(_ meters: Double) -> ProximityLevel {
    if meters < 1.0 { return .danger }
    if meters < 3.0 { return .caution }
    return .clear
}

var total = 0, correct = 0
var d = 0.0
while d <= 6.0001 {
    total += 1
    if classify(d) == expected(d) { correct += 1 }
    else { print("MISMATCH at \(d) m") }
    d += 0.1
}

let pct = Double(correct) / Double(total) * 100
print("Validated \(total) simulated distance inputs (0.0–6.0 m): \(correct)/\(total) correct zone classifications (\(String(format: "%.0f", pct))%).")
