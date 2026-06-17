import SwiftUI

/// Categories that group related accessibility patterns.
///
/// Each category has display metadata (name, icon, color) used in the
/// catalog section headers and pattern cards.
///
/// ## Adding a New Category
/// 1. Add a new case to this enum.
/// 2. Add display name, icon, and color in the computed properties.
/// 3. Create a new folder under `PatternExamples/`.
/// 4. Add pattern entries to `patterns.json`.
enum PatternCategory: String, Codable, CaseIterable, Identifiable {
    case buttonsAndLabels
    case cardsAndGrouping
    case formsAndInput
    case listsAndNavigation
    case mediaControls
    case customControls

    var id: String { rawValue }

    /// Human-readable name for section headers.
    var displayName: String {
        switch self {
        case .buttonsAndLabels:    return "Buttons & Labels"
        case .cardsAndGrouping:    return "Cards & Grouping"
        case .formsAndInput:       return "Forms & Input"
        case .listsAndNavigation:  return "Lists & Navigation"
        case .mediaControls:       return "Media Controls"
        case .customControls:      return "Custom Controls"
        }
    }

    /// SF Symbol name for category icons.
    var iconName: String {
        switch self {
        case .buttonsAndLabels:    return "hand.tap"
        case .cardsAndGrouping:    return "rectangle.on.rectangle"
        case .formsAndInput:       return "text.cursor"
        case .listsAndNavigation:  return "list.bullet"
        case .mediaControls:       return "play.rectangle"
        case .customControls:      return "slider.horizontal.3"
        }
    }

    /// Accent color for this category.
    ///
    /// Colors are chosen for sufficient contrast in both Light and Dark Mode.
    var color: Color {
        switch self {
        case .buttonsAndLabels:    return .blue
        case .cardsAndGrouping:    return .purple
        case .formsAndInput:       return .orange
        case .listsAndNavigation:  return .green
        case .mediaControls:       return .pink
        case .customControls:      return .teal
        }
    }

    /// The number of patterns in this category.
    var patternCount: Int {
        switch self {
        case .buttonsAndLabels:    return 4
        case .cardsAndGrouping:    return 3
        case .formsAndInput:       return 4
        case .listsAndNavigation:  return 3
        case .mediaControls:       return 3
        case .customControls:      return 3
        }
    }
}
