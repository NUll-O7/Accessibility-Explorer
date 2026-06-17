import SwiftUI
import Observation

/// ViewModel for the Testing Checklist screen.
///
/// Manages checklist items with UserDefaults persistence for completion state.
@Observable
@MainActor
final class TestingChecklistViewModel {
    // MARK: - State

    /// All checklist items organized by testing category.
    var checklistItems: [TestingChecklistItem]

    // MARK: - Computed Properties

    /// Items grouped by testing category, maintaining enum order.
    var groupedItems: [(category: TestingChecklistItem.TestingCategory, items: [TestingChecklistItem])] {
        let grouped = Dictionary(grouping: checklistItems, by: \.category)
        return TestingChecklistItem.TestingCategory.allCases.compactMap { category in
            guard let items = grouped[category], !items.isEmpty else { return nil }
            return (category: category, items: items)
        }
    }

    /// Overall completion percentage (0.0–1.0).
    var completionPercentage: Double {
        guard !checklistItems.isEmpty else { return 0 }
        let completed = checklistItems.filter(\.isCompleted).count
        return Double(completed) / Double(checklistItems.count)
    }

    /// Human-readable completion text.
    var completionText: String {
        let completed = checklistItems.filter(\.isCompleted).count
        return "\(completed) of \(checklistItems.count) completed"
    }

    // MARK: - Private

    private let userDefaultsKey = "testing_checklist_completion"

    // MARK: - Init

    init() {
        self.checklistItems = Self.defaultItems()
        loadSavedState()
    }

    // MARK: - Actions

    /// Toggle the completion state of a checklist item.
    func toggleItem(_ item: TestingChecklistItem) {
        guard let index = checklistItems.firstIndex(where: { $0.id == item.id }) else { return }
        checklistItems[index].isCompleted.toggle()
        saveState()
    }

    /// Reset all items to uncompleted.
    func resetAll() {
        for index in checklistItems.indices {
            checklistItems[index].isCompleted = false
        }
        saveState()
    }

    // MARK: - Persistence

    private func saveState() {
        let completedIds = checklistItems.filter(\.isCompleted).map(\.id)
        UserDefaults.standard.set(completedIds, forKey: userDefaultsKey)
    }

    private func loadSavedState() {
        guard let completedIds = UserDefaults.standard.stringArray(forKey: userDefaultsKey) else {
            return
        }
        for index in checklistItems.indices {
            checklistItems[index].isCompleted = completedIds.contains(checklistItems[index].id)
        }
    }

    // MARK: - Default Items

    private static func defaultItems() -> [TestingChecklistItem] {
        [
            // VoiceOver
            TestingChecklistItem(
                id: "vo-navigate",
                title: "Navigate all screens",
                description: "Swipe through every screen with VoiceOver. Verify all elements are reachable and in logical order.",
                category: .voiceOver,
                isCompleted: false
            ),
            TestingChecklistItem(
                id: "vo-labels",
                title: "Verify labels and hints",
                description: "Check that all buttons, images, and controls have meaningful labels. No raw SF Symbol names.",
                category: .voiceOver,
                isCompleted: false
            ),
            TestingChecklistItem(
                id: "vo-focus-order",
                title: "Test focus order",
                description: "Verify VoiceOver reads elements in the order that matches visual layout and logical flow.",
                category: .voiceOver,
                isCompleted: false
            ),
            TestingChecklistItem(
                id: "vo-actions",
                title: "Check Actions rotor",
                description: "For cards with multiple actions, use the Actions rotor (two-finger rotate) to verify all actions are discoverable.",
                category: .voiceOver,
                isCompleted: false
            ),

            // Dynamic Type
            TestingChecklistItem(
                id: "dt-default",
                title: "Test at default size",
                description: "Verify layouts look correct with the system default text size.",
                category: .dynamicType,
                isCompleted: false
            ),
            TestingChecklistItem(
                id: "dt-ax3",
                title: "Test at AX3",
                description: "Settings → Accessibility → Display & Text Size → Larger Text. Set to third notch from right.",
                category: .dynamicType,
                isCompleted: false
            ),
            TestingChecklistItem(
                id: "dt-ax5",
                title: "Test at AX5 (maximum)",
                description: "Set to maximum accessibility size. Verify no text is truncated or clipped. Layouts should adapt.",
                category: .dynamicType,
                isCompleted: false
            ),

            // Color & Contrast
            TestingChecklistItem(
                id: "cc-dark",
                title: "Test Dark Mode",
                description: "Toggle Dark Mode in Control Center or Settings → Display & Brightness. Verify all text is readable.",
                category: .colorAndContrast,
                isCompleted: false
            ),
            TestingChecklistItem(
                id: "cc-high-contrast",
                title: "Enable Increase Contrast",
                description: "Settings → Accessibility → Display & Text Size → Increase Contrast. Verify borders and text remain clear.",
                category: .colorAndContrast,
                isCompleted: false
            ),
            TestingChecklistItem(
                id: "cc-no-color-only",
                title: "No color-only information",
                description: "Verify that color is not the only way information is conveyed. Icons or text should supplement color cues.",
                category: .colorAndContrast,
                isCompleted: false
            ),

            // Motion & Animations
            TestingChecklistItem(
                id: "ma-reduce-motion",
                title: "Enable Reduce Motion",
                description: "Settings → Accessibility → Motion → Reduce Motion. Verify animations are suppressed or simplified.",
                category: .motionAndAnimations,
                isCompleted: false
            ),
            TestingChecklistItem(
                id: "ma-essential",
                title: "Verify essential functionality",
                description: "With Reduce Motion on, verify no essential information is lost when animations are disabled.",
                category: .motionAndAnimations,
                isCompleted: false
            ),

            // Switch Control
            TestingChecklistItem(
                id: "sc-navigate",
                title: "Navigate with Switch Control",
                description: "Settings → Accessibility → Switch Control. Verify all interactive elements are reachable via scanning.",
                category: .switchControl,
                isCompleted: false
            ),
            TestingChecklistItem(
                id: "sc-reachable",
                title: "Verify all elements reachable",
                description: "Ensure no interactive element is skipped by Switch Control scanning. All buttons and controls should highlight.",
                category: .switchControl,
                isCompleted: false
            ),
        ]
    }
}
