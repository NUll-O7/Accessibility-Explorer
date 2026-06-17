import XCTest
@testable import AccessibilityPatternExplorer

/// Unit tests for HomeViewModel.
///
/// Tests pattern loading, search filtering, and category grouping.
@MainActor
final class HomeViewModelTests: XCTestCase {

    // MARK: - Load Patterns

    func test_loadPatterns_success_populatesPatternsArray() async {
        let mockPatterns = MockPatternRepository.samplePatterns
        let mock = MockPatternRepository(result: .success(mockPatterns))
        let sut = HomeViewModel(repository: mock)

        await sut.loadPatterns()

        XCTAssertEqual(sut.patterns.count, mockPatterns.count)
        XCTAssertFalse(sut.isLoading)
        XCTAssertNil(sut.errorMessage)
    }

    func test_loadPatterns_failure_setsErrorMessage() async {
        let mock = MockPatternRepository(result: .failure(PatternLoadingError.fileNotFound))
        let sut = HomeViewModel(repository: mock)

        await sut.loadPatterns()

        XCTAssertTrue(sut.patterns.isEmpty)
        XCTAssertFalse(sut.isLoading)
        XCTAssertNotNil(sut.errorMessage)
    }

    // MARK: - Search Filtering

    func test_filteredPatterns_noSearchText_returnsAll() async {
        let mock = MockPatternRepository(result: .success(MockPatternRepository.samplePatterns))
        let sut = HomeViewModel(repository: mock)
        await sut.loadPatterns()

        sut.searchText = ""

        XCTAssertEqual(sut.filteredPatterns.count, MockPatternRepository.samplePatterns.count)
    }

    func test_filteredPatterns_matchingTitle_filtersCorrectly() async {
        let mock = MockPatternRepository(result: .success(MockPatternRepository.samplePatterns))
        let sut = HomeViewModel(repository: mock)
        await sut.loadPatterns()

        sut.searchText = "Icon"

        XCTAssertTrue(sut.filteredPatterns.allSatisfy {
            $0.title.lowercased().contains("icon") ||
            $0.shortDescription.lowercased().contains("icon")
        })
    }

    func test_filteredPatterns_noMatch_returnsEmpty() async {
        let mock = MockPatternRepository(result: .success(MockPatternRepository.samplePatterns))
        let sut = HomeViewModel(repository: mock)
        await sut.loadPatterns()

        sut.searchText = "xyznonexistent"

        XCTAssertTrue(sut.filteredPatterns.isEmpty)
        XCTAssertTrue(sut.isSearchEmpty)
    }

    // MARK: - Grouped Patterns

    func test_groupedPatterns_groupsByCategory() async {
        let mock = MockPatternRepository(result: .success(MockPatternRepository.samplePatterns))
        let sut = HomeViewModel(repository: mock)
        await sut.loadPatterns()

        let grouped = sut.groupedPatterns

        // Each group should have patterns of only that category
        for group in grouped {
            XCTAssertTrue(group.patterns.allSatisfy { $0.category == group.category })
        }
    }

    func test_groupedPatterns_followsCategoryEnumOrder() async {
        let mock = MockPatternRepository(result: .success(MockPatternRepository.samplePatterns))
        let sut = HomeViewModel(repository: mock)
        await sut.loadPatterns()

        let categoryOrder = sut.groupedPatterns.map(\.category)
        let expectedOrder = PatternCategory.allCases.filter { cat in
            categoryOrder.contains(cat)
        }

        XCTAssertEqual(categoryOrder, expectedOrder)
    }
}
