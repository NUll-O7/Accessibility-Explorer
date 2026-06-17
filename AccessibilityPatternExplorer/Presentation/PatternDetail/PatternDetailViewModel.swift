import SwiftUI
import Observation

/// ViewModel for the Pattern Detail screen.
///
/// Manages the Bad/Fixed toggle state and provides computed properties
/// for the currently displayed content (description, code snippet).
@Observable
@MainActor
final class PatternDetailViewModel {
    // MARK: - State

    /// The pattern being displayed.
    let pattern: Pattern

    /// Currently selected version (bad or fixed).
    var selectedVersion: PatternVersion = .bad

    // MARK: - Computed Properties

    /// Description for the currently selected version.
    var currentDescription: String {
        switch selectedVersion {
        case .bad:   return pattern.badDescription
        case .fixed: return pattern.fixedDescription
        }
    }

    /// Code snippet for the currently selected version.
    var currentCodeSnippet: String {
        switch selectedVersion {
        case .bad:   return pattern.badCodeSnippet
        case .fixed: return pattern.fixedCodeSnippet
        }
    }

    /// Title for the explanation section.
    var explanationTitle: String {
        switch selectedVersion {
        case .bad:   return "What's Wrong"
        case .fixed: return "What's Fixed"
        }
    }

    /// SF Symbol for the explanation section header.
    var explanationIcon: String {
        switch selectedVersion {
        case .bad:   return "xmark.circle.fill"
        case .fixed: return "checkmark.circle.fill"
        }
    }

    /// Color for the explanation section based on version.
    var explanationColor: Color {
        switch selectedVersion {
        case .bad:   return .red
        case .fixed: return .green
        }
    }

    // MARK: - Init

    init(pattern: Pattern) {
        self.pattern = pattern
    }
}

// MARK: - Pattern Version

/// Represents the two versions of each accessibility pattern.
enum PatternVersion: String, CaseIterable, Identifiable {
    case bad
    case fixed

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .bad:   return "❌ Bad"
        case .fixed: return "✅ Fixed"
        }
    }
}
