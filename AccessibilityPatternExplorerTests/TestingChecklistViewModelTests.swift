import XCTest
@testable import AccessibilityPatternExplorer

/// Unit tests for TestingChecklistViewModel.
@MainActor
final class TestingChecklistViewModelTests: XCTestCase {

    // MARK: - Initial State

    func test_initialState_hasChecklistItems() {
        let sut = TestingChecklistViewModel()

        XCTAssertFalse(sut.checklistItems.isEmpty)
    }

    func test_initialState_allGroupsPresent() {
        let sut = TestingChecklistViewModel()

        let categories = Set(sut.checklistItems.map(\.category))
        XCTAssertTrue(categories.contains(.voiceOver))
        XCTAssertTrue(categories.contains(.dynamicType))
        XCTAssertTrue(categories.contains(.colorAndContrast))
    }

    // MARK: - Toggle

    func test_toggleItem_togglesCompletionState() {
        let sut = TestingChecklistViewModel()
        let item = sut.checklistItems[0]
        let initialState = item.isCompleted

        sut.toggleItem(item)

        XCTAssertEqual(sut.checklistItems[0].isCompleted, !initialState)
    }

    // MARK: - Completion Percentage

    func test_completionPercentage_startsAtZero() {
        let sut = TestingChecklistViewModel()
        // Reset any saved state
        sut.resetAll()

        XCTAssertEqual(sut.completionPercentage, 0.0)
    }

    func test_completionPercentage_updatesOnToggle() {
        let sut = TestingChecklistViewModel()
        sut.resetAll()
        let item = sut.checklistItems[0]

        sut.toggleItem(item)

        XCTAssertGreaterThan(sut.completionPercentage, 0.0)
    }

    // MARK: - Reset

    func test_resetAll_marksAllIncomplete() {
        let sut = TestingChecklistViewModel()
        // Complete a few items
        sut.toggleItem(sut.checklistItems[0])
        sut.toggleItem(sut.checklistItems[1])

        sut.resetAll()

        XCTAssertTrue(sut.checklistItems.allSatisfy { !$0.isCompleted })
        XCTAssertEqual(sut.completionPercentage, 0.0)
    }

    // MARK: - Grouping

    func test_groupedItems_followsCategoryOrder() {
        let sut = TestingChecklistViewModel()
        let categoryOrder = sut.groupedItems.map(\.category)

        // Verify enum ordering is preserved
        for i in 0..<categoryOrder.count - 1 {
            let currentIndex = TestingChecklistItem.TestingCategory.allCases.firstIndex(of: categoryOrder[i])!
            let nextIndex = TestingChecklistItem.TestingCategory.allCases.firstIndex(of: categoryOrder[i + 1])!
            XCTAssertLessThan(currentIndex, nextIndex)
        }
    }
}
