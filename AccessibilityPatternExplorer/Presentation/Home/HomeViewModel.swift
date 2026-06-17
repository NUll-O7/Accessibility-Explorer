import SwiftUI
import Observation

/// ViewModel for the Home screen (pattern catalog).
///
/// Manages the list of patterns, search filtering, and grouping by category.
/// Uses `@Observable` (iOS 17+) for efficient SwiftUI observation.
@Observable
@MainActor
final class HomeViewModel {
    // MARK: - Published State

    /// All loaded patterns from the repository.
    private(set) var patterns: [Pattern] = []

    /// Current search query entered by the user.
    var searchText: String = ""

    /// Loading state for the initial data fetch.
    private(set) var isLoading: Bool = false

    /// Error message if pattern loading fails.
    private(set) var errorMessage: String?

    // MARK: - Dependencies

    private let repository: PatternRepositoryProtocol

    // MARK: - Computed Properties

    /// Patterns filtered by the current search query.
    ///
    /// Matches against title and short description (case-insensitive).
    var filteredPatterns: [Pattern] {
        guard !searchText.isEmpty else { return patterns }
        let query = searchText.lowercased()
        return patterns.filter { pattern in
            pattern.title.lowercased().contains(query) ||
            pattern.shortDescription.lowercased().contains(query) ||
            pattern.category.displayName.lowercased().contains(query)
        }
    }

    /// Patterns grouped by category, maintaining the category enum order.
    ///
    /// Returns an array of tuples so SwiftUI can iterate with `ForEach`.
    var groupedPatterns: [(category: PatternCategory, patterns: [Pattern])] {
        let grouped = Dictionary(grouping: filteredPatterns, by: \.category)
        return PatternCategory.allCases.compactMap { category in
            guard let categoryPatterns = grouped[category], !categoryPatterns.isEmpty else {
                return nil
            }
            return (category: category, patterns: categoryPatterns)
        }
    }

    /// Whether the search returned no results.
    var isSearchEmpty: Bool {
        !searchText.isEmpty && filteredPatterns.isEmpty
    }

    /// Total number of patterns loaded.
    var totalPatternCount: Int {
        patterns.count
    }

    // MARK: - Init

    init(repository: PatternRepositoryProtocol) {
        self.repository = repository
    }

    // MARK: - Actions

    /// Loads all patterns from the repository.
    func loadPatterns() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            patterns = try await repository.loadAllPatterns()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
