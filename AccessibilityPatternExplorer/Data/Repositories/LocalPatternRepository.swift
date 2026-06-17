import Foundation

/// Loads pattern data from the bundled `patterns.json` file.
///
/// This is the production implementation of `PatternRepositoryProtocol`.
/// It reads from the app bundle, decodes JSON into domain models, and
/// caches the result in memory to avoid repeated disk I/O.
///
/// ## Scalability
/// To add a remote data source, create a new class conforming to
/// `PatternRepositoryProtocol` that fetches from a REST API.
/// Swap it in `AppDependencies` — no ViewModel changes needed.
final class LocalPatternRepository: PatternRepositoryProtocol, @unchecked Sendable {
    /// In-memory cache of decoded patterns.
    private var cachedPatterns: [Pattern]?

    func loadAllPatterns() async throws -> [Pattern] {
        // Return cached data if available.
        if let cached = cachedPatterns {
            return cached
        }

        guard let url = Bundle.main.url(forResource: "patterns", withExtension: "json") else {
            throw PatternLoadingError.fileNotFound
        }

        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        let patterns = try decoder.decode([Pattern].self, from: data)

        // Cache for subsequent calls.
        cachedPatterns = patterns
        return patterns
    }
}

// MARK: - Errors

/// Errors that can occur when loading pattern data.
enum PatternLoadingError: LocalizedError {
    case fileNotFound

    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "Could not find patterns.json in the app bundle."
        }
    }
}
