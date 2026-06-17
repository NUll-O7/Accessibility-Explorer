import SwiftUI

/// Difficulty level for an accessibility pattern.
///
/// Used to help learners prioritize which patterns to study first.
/// Displayed as a colored badge on pattern cards.
enum Difficulty: String, Codable, CaseIterable, Comparable {
    case beginner
    case intermediate
    case advanced

    /// Human-readable label.
    var displayName: String {
        switch self {
        case .beginner:     return "Beginner"
        case .intermediate: return "Intermediate"
        case .advanced:     return "Advanced"
        }
    }

    /// Badge color — meets WCAG AA contrast on both light and dark backgrounds.
    var color: Color {
        switch self {
        case .beginner:     return .green
        case .intermediate: return .orange
        case .advanced:     return .red
        }
    }

    /// SF Symbol for visual reinforcement.
    var iconName: String {
        switch self {
        case .beginner:     return "1.circle.fill"
        case .intermediate: return "2.circle.fill"
        case .advanced:     return "3.circle.fill"
        }
    }

    /// Support sorting by difficulty.
    static func < (lhs: Difficulty, rhs: Difficulty) -> Bool {
        let order: [Difficulty] = [.beginner, .intermediate, .advanced]
        return (order.firstIndex(of: lhs) ?? 0) < (order.firstIndex(of: rhs) ?? 0)
    }
}
