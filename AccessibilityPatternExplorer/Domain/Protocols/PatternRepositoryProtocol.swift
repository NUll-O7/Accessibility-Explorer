import Foundation

/// Contract for accessing accessibility pattern data.
///
/// **Why a protocol?**
/// - ViewModels depend on this abstraction, not a concrete implementation.
/// - Unit tests inject `MockPatternRepository` for deterministic testing.
/// - A future `RemotePatternRepository` can be swapped in without changing ViewModels.
///
/// All methods are `async` to support both synchronous (local JSON) and
/// asynchronous (network) implementations uniformly.
protocol PatternRepositoryProtocol: Sendable {
    /// Loads all available patterns.
    func loadAllPatterns() async throws -> [Pattern]

    /// Loads patterns filtered by category.
    func loadPatterns(for category: PatternCategory) async throws -> [Pattern]

    /// Loads a single pattern by its unique identifier.
    func loadPattern(byId id: String) async throws -> Pattern?
}

// MARK: - Default Implementations

extension PatternRepositoryProtocol {
    /// Default: filter the full list by category.
    func loadPatterns(for category: PatternCategory) async throws -> [Pattern] {
        let all = try await loadAllPatterns()
        return all.filter { $0.category == category }
    }

    /// Default: find by ID in the full list.
    func loadPattern(byId id: String) async throws -> Pattern? {
        let all = try await loadAllPatterns()
        return all.first { $0.id == id }
    }
}
