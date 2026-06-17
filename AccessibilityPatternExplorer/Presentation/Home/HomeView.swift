import SwiftUI

/// The main catalog screen showing all accessibility patterns grouped by category.
///
/// ## Accessibility
/// - Section headers use `.isHeader` trait for VoiceOver Headings rotor navigation.
/// - Pattern cards are grouped as single accessible elements.
/// - Search field has descriptive prompt text.
/// - Loading and error states are announced appropriately.
struct HomeView: View {
    @Bindable var viewModel: HomeViewModel
    @Environment(AppRouter.self) private var router

    var body: some View {
        Group {
            if viewModel.isLoading {
                loadingView
            } else if let error = viewModel.errorMessage {
                errorView(message: error)
            } else if viewModel.isSearchEmpty {
                emptySearchView
            } else {
                patternCatalog
            }
        }
        .navigationTitle("Accessibility Patterns")
        .searchable(
            text: $viewModel.searchText,
            prompt: "Search patterns..."
        )
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    router.navigate(to: .testingChecklist)
                } label: {
                    Label("Testing Checklist", systemImage: "checklist")
                }
                .accessibilityHint("Opens the accessibility testing checklist")
            }
        }
        .task {
            if viewModel.patterns.isEmpty {
                await viewModel.loadPatterns()
            }
        }
    }

    // MARK: - Catalog Content

    private var patternCatalog: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: AppSpacing.xl) {
                // Summary header
                summaryHeader

                // Pattern sections grouped by category
                ForEach(viewModel.groupedPatterns, id: \.category) { group in
                    patternSection(
                        category: group.category,
                        patterns: group.patterns
                    )
                }
            }
            .padding(.horizontal, AppSpacing.md)
            .padding(.bottom, AppSpacing.xxl)
        }
    }

    // MARK: - Summary Header

    private var summaryHeader: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            Text("Learn by comparing")
                .font(AppTypography.headline)
                .foregroundStyle(AppColors.primaryText)

            Text("Explore \(viewModel.totalPatternCount) patterns showing common accessibility mistakes and their fixes. Test with VoiceOver to feel the difference.")
                .font(AppTypography.subheadline)
                .foregroundStyle(AppColors.secondaryText)
        }
        .padding(.top, AppSpacing.xs)
        .accessibilityElement(children: .combine)
    }

    // MARK: - Pattern Section

    private func patternSection(
        category: PatternCategory,
        patterns: [Pattern]
    ) -> some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            // Section header
            sectionHeader(for: category, count: patterns.count)

            // Pattern cards
            ForEach(patterns) { pattern in
                Button {
                    router.navigate(to: .patternDetail(pattern))
                } label: {
                    PatternCardView(pattern: pattern)
                }
                .buttonStyle(.plain)
                .accessibilityHint("Opens pattern detail with bad and fixed examples")
            }
        }
    }

    /// Section header with category icon, name, and pattern count.
    ///
    /// **Accessibility**: Marked as `.isHeader` so VoiceOver's Headings rotor
    /// can jump between sections quickly.
    private func sectionHeader(
        for category: PatternCategory,
        count: Int
    ) -> some View {
        HStack(spacing: AppSpacing.xs) {
            Image(systemName: category.iconName)
                .font(.title3)
                .foregroundStyle(category.color)
                .frame(width: 28, height: 28)

            Text(category.displayName)
                .font(AppTypography.title)
                .foregroundStyle(AppColors.primaryText)

            Spacer()

            Text("\(count)")
                .font(AppTypography.caption)
                .fontWeight(.medium)
                .foregroundStyle(AppColors.secondaryText)
                .padding(.horizontal, AppSpacing.xs)
                .padding(.vertical, AppSpacing.xxs)
                .background(
                    Capsule()
                        .fill(AppColors.secondaryBackground)
                )
        }
        .padding(.top, AppSpacing.sm)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isHeader)
        .accessibilityLabel("\(category.displayName), \(count) patterns")
    }

    // MARK: - State Views

    private var loadingView: some View {
        VStack(spacing: AppSpacing.md) {
            ProgressView()
                .controlSize(.large)
            Text("Loading patterns…")
                .font(AppTypography.subheadline)
                .foregroundStyle(AppColors.secondaryText)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Loading patterns")
    }

    private func errorView(message: String) -> some View {
        ContentUnavailableView {
            Label("Unable to Load", systemImage: "exclamationmark.triangle")
        } description: {
            Text(message)
        } actions: {
            Button("Try Again") {
                Task { await viewModel.loadPatterns() }
            }
        }
    }

    private var emptySearchView: some View {
        ContentUnavailableView.search(text: viewModel.searchText)
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        HomeView(
            viewModel: HomeViewModel(
                repository: LocalPatternRepository()
            )
        )
    }
    .environment(AppRouter())
}
