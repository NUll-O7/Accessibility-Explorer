import SwiftUI

/// Centralized accessibility identifiers for UI testing.
///
/// Using an enum prevents typos and makes identifiers discoverable.
/// Reference these in both Views (`.accessibilityIdentifier(...)`)
/// and UI tests (`app.buttons[AccessibilityID.Home.checklistButton]`).
enum AccessibilityID {
    enum Home {
        static let checklistButton = "home_checklist_button"
        static let searchField = "home_search_field"
        static func patternCard(_ id: String) -> String { "pattern_card_\(id)" }
        static func sectionHeader(_ category: String) -> String { "section_header_\(category)" }
    }

    enum Detail {
        static let versionPicker = "detail_version_picker"
        static let liveDemo = "detail_live_demo"
        static let copyCodeButton = "detail_copy_code"
    }

    enum Checklist {
        static let resetButton = "checklist_reset_button"
        static let progressBar = "checklist_progress_bar"
        static func checklistItem(_ id: String) -> String { "checklist_item_\(id)" }
    }
}
