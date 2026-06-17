import SwiftUI
import Observation

// MARK: - Navigation Destinations

/// Type-safe enum of all navigation destinations in the app.
///
/// Each case carries the data needed to construct the destination view.
/// Using an enum (vs `NavigationPath`) gives us compile-time safety and
/// makes it easy to test navigation by inspecting `router.path`.
enum AppDestination: Hashable {
    case patternDetail(Pattern)
    case testingChecklist
}

// MARK: - Router

/// Centralized navigation controller for the app.
///
/// Injected into the environment so any child view can trigger navigation
/// without needing to pass closures or bindings through the view hierarchy.
///
/// Uses `@Observable` (iOS 17+) for modern, efficient observation
/// without the boilerplate of `ObservableObject` + `@Published`.
@Observable
final class AppRouter {
    /// The navigation stack path. Bound to `NavigationStack(path:)`.
    var path: [AppDestination] = []

    /// Push a new destination onto the navigation stack.
    func navigate(to destination: AppDestination) {
        path.append(destination)
    }

    /// Pop the top destination off the stack.
    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    /// Pop all destinations, returning to the root view.
    func popToRoot() {
        path.removeAll()
    }
}
