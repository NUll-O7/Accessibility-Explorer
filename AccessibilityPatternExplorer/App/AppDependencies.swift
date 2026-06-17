import SwiftUI
import Observation

/// Lightweight dependency container for the app.
///
/// Holds protocol-typed references to all shared services and repositories.
/// Injected into the SwiftUI environment so ViewModels can receive
/// their dependencies via initializer injection.
///
/// **Scalability**: To swap to a remote API, create a `RemotePatternRepository`
/// conforming to `PatternRepositoryProtocol` and change the initializer here.
/// No other code needs to change.
@Observable
final class AppDependencies {
    /// The repository used to load accessibility pattern data.
    let patternRepository: PatternRepositoryProtocol

    /// Initializes dependencies with default (local) implementations.
    ///
    /// - Parameter patternRepository: Override for testing or preview.
    init(patternRepository: PatternRepositoryProtocol = LocalPatternRepository()) {
        self.patternRepository = patternRepository
    }
}
