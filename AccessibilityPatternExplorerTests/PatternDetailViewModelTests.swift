import XCTest
@testable import AccessibilityPatternExplorer

/// Unit tests for PatternDetailViewModel.
@MainActor
final class PatternDetailViewModelTests: XCTestCase {

    private func makeSUT() -> PatternDetailViewModel {
        PatternDetailViewModel(pattern: MockPatternRepository.samplePatterns[0])
    }

    // MARK: - Initial State

    func test_initialState_defaultsToBadVersion() {
        let sut = makeSUT()

        XCTAssertEqual(sut.selectedVersion, .bad)
    }

    // MARK: - Version Toggle

    func test_selectingFixed_updatesCurrentDescription() {
        let sut = makeSUT()
        let badDescription = sut.currentDescription

        sut.selectedVersion = .fixed

        XCTAssertNotEqual(sut.currentDescription, badDescription)
        XCTAssertEqual(sut.currentDescription, sut.pattern.fixedDescription)
    }

    func test_selectingBad_showsBadDescription() {
        let sut = makeSUT()
        sut.selectedVersion = .fixed
        sut.selectedVersion = .bad

        XCTAssertEqual(sut.currentDescription, sut.pattern.badDescription)
    }

    func test_currentCodeSnippet_matchesSelectedVersion() {
        let sut = makeSUT()

        sut.selectedVersion = .bad
        XCTAssertEqual(sut.currentCodeSnippet, sut.pattern.badCodeSnippet)

        sut.selectedVersion = .fixed
        XCTAssertEqual(sut.currentCodeSnippet, sut.pattern.fixedCodeSnippet)
    }

    // MARK: - Explanation Metadata

    func test_explanationTitle_changesWithVersion() {
        let sut = makeSUT()

        sut.selectedVersion = .bad
        XCTAssertEqual(sut.explanationTitle, "What's Wrong")

        sut.selectedVersion = .fixed
        XCTAssertEqual(sut.explanationTitle, "What's Fixed")
    }

    func test_explanationIcon_changesWithVersion() {
        let sut = makeSUT()

        sut.selectedVersion = .bad
        XCTAssertEqual(sut.explanationIcon, "xmark.circle.fill")

        sut.selectedVersion = .fixed
        XCTAssertEqual(sut.explanationIcon, "checkmark.circle.fill")
    }
}
