import SwiftUI

/// The main entry point for Accessibility Pattern Explorer.
///
/// Sets up the app's dependency graph, navigation infrastructure, and
/// environment values that flow down to all child views.
@main
struct AccessibilityPatternExplorerApp: App {
    @State private var router = AppRouter()
    @State private var dependencies = AppDependencies()

    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                HomeView(
                    viewModel: HomeViewModel(
                        repository: dependencies.patternRepository
                    )
                )
                .navigationDestination(for: AppDestination.self) { destination in
                    destinationView(for: destination)
                }
            }
            .environment(router)
            .environment(dependencies)
            .tint(AppColors.accent)
        }
    }

    /// Maps navigation destinations to their corresponding views.
    ///
    /// Centralized here to keep navigation logic in one place.
    /// Each destination receives its dependencies via initializer injection.
    @ViewBuilder
    private func destinationView(for destination: AppDestination) -> some View {
        switch destination {
        case .patternDetail(let pattern):
            PatternDetailView(
                viewModel: PatternDetailViewModel(pattern: pattern)
            )
        case .testingChecklist:
            TestingChecklistView(
                viewModel: TestingChecklistViewModel()
            )
        }
    }
}
