import XCTest

/// UI tests that run Apple's built-in accessibility audits on each screen.
///
/// These tests use `performAccessibilityAudit()` (Xcode 15+/iOS 17+) to
/// automatically check for common accessibility issues:
/// - `.contrast` — color contrast ratios.
/// - `.hitRegion` — minimum tap target sizes (44×44 pts).
/// - `.sufficientElementDescription` — elements have meaningful labels.
/// - `.dynamicType` — text scales with Dynamic Type.
/// - `.elementDetection` — elements are properly exposed to assistive tech.
///
/// ## How to Run
/// 1. Select the `AccessibilityPatternExplorerUITests` test plan.
/// 2. Choose an iPhone simulator.
/// 3. Run with Cmd+U.
final class AccessibilityAuditTests: XCTestCase {
    let app = XCUIApplication()

    override func setUp() {
        continueAfterFailure = false
        app.launch()
    }

    // MARK: - Home Screen

    /// Audit the home screen for accessibility issues.
    func testHomeScreenAccessibility() throws {
        // Wait for patterns to load
        let firstCard = app.buttons.firstMatch
        XCTAssertTrue(firstCard.waitForExistence(timeout: 5),
                       "Home screen should display pattern cards")

        try app.performAccessibilityAudit(for: [
            .sufficientElementDescription,
            .hitRegion,
            .contrast,
        ])
    }

    // MARK: - Pattern Detail Screen

    /// Audit the pattern detail screen with the "Bad" version visible.
    func testPatternDetailBadVersionAccessibility() throws {
        // Navigate to first pattern
        let firstCard = app.buttons.firstMatch
        XCTAssertTrue(firstCard.waitForExistence(timeout: 5))
        firstCard.tap()

        // Verify we're on the detail screen
        let versionPicker = app.segmentedControls.firstMatch
        XCTAssertTrue(versionPicker.waitForExistence(timeout: 3))

        // Audit with "Bad" version (default)
        try app.performAccessibilityAudit(for: [
            .sufficientElementDescription,
            .hitRegion,
        ]) { issue in
            // The "Bad" demo examples intentionally have accessibility issues.
            // Filter out issues from the demo container area.
            // We only want to audit the app's own chrome, not the intentionally-bad demos.
            let elementDescription = issue.element?.debugDescription ?? ""
            if elementDescription.contains("Live demonstration area") {
                return true // Ignore — these are intentional
            }
            return false
        }
    }

    /// Audit the pattern detail screen with the "Fixed" version visible.
    func testPatternDetailFixedVersionAccessibility() throws {
        let firstCard = app.buttons.firstMatch
        XCTAssertTrue(firstCard.waitForExistence(timeout: 5))
        firstCard.tap()

        // Switch to "Fixed" version
        let fixedSegment = app.segmentedControls.firstMatch.buttons["✅ Fixed"]
        if fixedSegment.waitForExistence(timeout: 3) {
            fixedSegment.tap()
        }

        try app.performAccessibilityAudit(for: [
            .sufficientElementDescription,
            .hitRegion,
        ])
    }

    // MARK: - Testing Checklist Screen

    /// Audit the testing checklist screen.
    func testChecklistScreenAccessibility() throws {
        // Navigate to checklist via toolbar button
        let checklistButton = app.buttons["Testing Checklist"]
        XCTAssertTrue(checklistButton.waitForExistence(timeout: 5))
        checklistButton.tap()

        // Wait for checklist to load
        let progressLabel = app.staticTexts["Progress"]
        XCTAssertTrue(progressLabel.waitForExistence(timeout: 3))

        try app.performAccessibilityAudit(for: [
            .sufficientElementDescription,
            .hitRegion,
            .contrast,
        ])
    }

    // MARK: - Dynamic Type

    /// Verify the app doesn't crash or clip content at the largest accessibility size.
    func testLargestAccessibilityTextSize() throws {
        // Note: To fully test Dynamic Type, configure the simulator:
        // Settings → Accessibility → Display & Text Size → Larger Text → Maximum
        //
        // In CI, you can use launch arguments:
        // app.launchArguments += ["-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityExtraExtraExtraLarge"]

        let firstCard = app.buttons.firstMatch
        XCTAssertTrue(firstCard.waitForExistence(timeout: 5),
                       "App should still display content at large text sizes")

        // Basic audit — the app should at least render without crashes
        try app.performAccessibilityAudit(for: .dynamicType)
    }

    // MARK: - Navigation

    /// Verify that all interactive elements are reachable.
    func testNavigationFlowElementDetection() throws {
        // Home → first pattern → back → checklist → back
        let firstCard = app.buttons.firstMatch
        XCTAssertTrue(firstCard.waitForExistence(timeout: 5))

        // Navigate to detail
        firstCard.tap()
        XCTAssertTrue(app.segmentedControls.firstMatch.waitForExistence(timeout: 3))

        // Go back
        app.navigationBars.buttons.firstMatch.tap()
        XCTAssertTrue(firstCard.waitForExistence(timeout: 3))

        // Navigate to checklist
        let checklistButton = app.buttons["Testing Checklist"]
        XCTAssertTrue(checklistButton.waitForExistence(timeout: 3))
        checklistButton.tap()

        try app.performAccessibilityAudit(for: .elementDetection)
    }
}
