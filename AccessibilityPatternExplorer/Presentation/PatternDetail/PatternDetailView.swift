import SwiftUI

/// Detail screen for a single accessibility pattern.
///
/// Shows the live Bad/Fixed demo, explanation, code snippets,
/// developer notes, API tags, and testing tips.
///
/// ## Accessibility
/// - All section headers have `.isHeader` trait for Headings rotor.
/// - Version picker is labeled as "Version selector".
/// - Live demo area has a descriptive accessibility label.
/// - Code snippet has a Copy button with hint.
struct PatternDetailView: View {
    @Bindable var viewModel: PatternDetailViewModel
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.lg) {
                // Header: category + difficulty
                headerSection

                // Short description
                Text(viewModel.pattern.shortDescription)
                    .font(AppTypography.body)
                    .foregroundStyle(AppColors.secondaryText)

                // Version toggle (Bad / Fixed)
                versionPicker

                // Live demo
                liveDemoSection

                // Explanation
                explanationSection

                // Code snippet
                codeSection

                // Developer notes
                developerNotesSection

                // APIs used
                apisSection

                // Testing tips
                testingTipsSection
            }
            .padding(.horizontal, AppSpacing.md)
            .padding(.bottom, AppSpacing.xxl)
        }
        .navigationTitle(viewModel.pattern.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Header

    private var headerSection: some View {
        HStack(spacing: AppSpacing.sm) {
            // Category badge
            Label(
                viewModel.pattern.category.displayName,
                systemImage: viewModel.pattern.category.iconName
            )
            .font(AppTypography.caption)
            .fontWeight(.medium)
            .foregroundStyle(viewModel.pattern.category.color)
            .padding(.horizontal, AppSpacing.xs)
            .padding(.vertical, AppSpacing.xxs)
            .background(
                Capsule()
                    .fill(viewModel.pattern.category.color.opacity(0.12))
            )

            // Difficulty badge
            DifficultyBadge(difficulty: viewModel.pattern.difficulty)

            Spacer()
        }
        .accessibilityElement(children: .combine)
    }

    // MARK: - Version Picker

    private var versionPicker: some View {
        Picker("Version", selection: $viewModel.selectedVersion) {
            ForEach(PatternVersion.allCases) { version in
                Text(version.displayName).tag(version)
            }
        }
        .pickerStyle(.segmented)
        .accessibilityLabel("Version selector")
        .accessibilityHint("Switch between the bad and fixed implementations")
    }

    // MARK: - Live Demo

    private var liveDemoSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            sectionHeader(
                title: "Live Demo",
                icon: "play.rectangle.fill",
                color: AppColors.accent
            )

            // Demo container with version-appropriate styling
            Group {
                switch viewModel.selectedVersion {
                case .bad:
                    PatternExampleRegistry.badView(for: viewModel.pattern.id)
                case .fixed:
                    PatternExampleRegistry.fixedView(for: viewModel.pattern.id)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(AppSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: AppSpacing.cornerRadius)
                    .fill(demoBgColor)
            )
            .overlay(
                RoundedRectangle(cornerRadius: AppSpacing.cornerRadius)
                    .strokeBorder(demoBorderColor, lineWidth: 1.5)
            )
            .animation(
                reduceMotion ? .none : .easeInOut(duration: 0.25),
                value: viewModel.selectedVersion
            )
            .accessibilityLabel("Live demonstration area, \(viewModel.selectedVersion.displayName) version")
        }
    }

    // MARK: - Explanation

    private var explanationSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            sectionHeader(
                title: viewModel.explanationTitle,
                icon: viewModel.explanationIcon,
                color: viewModel.explanationColor
            )

            Text(viewModel.currentDescription)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.primaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    // MARK: - Code Snippet

    private var codeSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            sectionHeader(
                title: "Code",
                icon: "chevron.left.forwardslash.chevron.right",
                color: .purple
            )

            CodeSnippetView(code: viewModel.currentCodeSnippet)
        }
    }

    // MARK: - Developer Notes

    private var developerNotesSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            sectionHeader(
                title: "Developer Notes",
                icon: "lightbulb.fill",
                color: .yellow
            )

            Text(viewModel.pattern.developerNotes)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.primaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    // MARK: - APIs Used

    private var apisSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            sectionHeader(
                title: "APIs Used",
                icon: "tag.fill",
                color: .teal
            )

            FlowLayout(spacing: AppSpacing.xs) {
                ForEach(viewModel.pattern.accessibilityAPIs, id: \.self) { api in
                    Text(api)
                        .font(AppTypography.codeSmall)
                        .foregroundStyle(AppColors.accent)
                        .padding(.horizontal, AppSpacing.xs)
                        .padding(.vertical, AppSpacing.xxs)
                        .background(
                            RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall)
                                .fill(AppColors.accent.opacity(0.1))
                        )
                }
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("APIs used: \(viewModel.pattern.accessibilityAPIs.joined(separator: ", "))")
        }
    }

    // MARK: - Testing Tips

    private var testingTipsSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            sectionHeader(
                title: "Testing Tips",
                icon: "iphone.radiowaves.left.and.right",
                color: .orange
            )

            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                ForEach(
                    Array(viewModel.pattern.testingTips.enumerated()),
                    id: \.offset
                ) { index, tip in
                    HStack(alignment: .top, spacing: AppSpacing.xs) {
                        Text("\(index + 1).")
                            .font(AppTypography.callout)
                            .fontWeight(.semibold)
                            .foregroundStyle(AppColors.secondaryText)
                            .frame(width: 24, alignment: .trailing)

                        Text(tip)
                            .font(AppTypography.callout)
                            .foregroundStyle(AppColors.primaryText)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
    }

    // MARK: - Helpers

    /// Reusable section header with icon and title.
    private func sectionHeader(
        title: String,
        icon: String,
        color: Color
    ) -> some View {
        Label(title, systemImage: icon)
            .font(AppTypography.headline)
            .foregroundStyle(color)
            .accessibilityAddTraits(.isHeader)
    }

    private var demoBgColor: Color {
        switch viewModel.selectedVersion {
        case .bad:   return AppColors.badBackground
        case .fixed: return AppColors.fixedBackground
        }
    }

    private var demoBorderColor: Color {
        switch viewModel.selectedVersion {
        case .bad:   return AppColors.badBorder
        case .fixed: return AppColors.fixedBorder
        }
    }
}

// MARK: - Flow Layout (for API tags)

/// A simple wrapping layout that flows items horizontally and wraps to new lines.
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {
        let result = arrange(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) {
        let result = arrange(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(
                at: CGPoint(
                    x: bounds.minX + position.x,
                    y: bounds.minY + position.y
                ),
                proposal: .unspecified
            )
        }
    }

    private func arrange(
        proposal: ProposedViewSize,
        subviews: Subviews
    ) -> (positions: [CGPoint], size: CGSize) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth, x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            positions.append(CGPoint(x: x, y: y))
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
        }

        return (
            positions: positions,
            size: CGSize(width: maxWidth, height: y + rowHeight)
        )
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        PatternDetailView(
            viewModel: PatternDetailViewModel(
                pattern: Pattern(
                    id: "buttons-icon-only",
                    title: "Icon-Only Buttons",
                    category: .buttonsAndLabels,
                    difficulty: .beginner,
                    shortDescription: "Icon buttons without labels are invisible to VoiceOver users.",
                    badDescription: "These buttons use SF Symbols without accessibilityLabel.",
                    fixedDescription: "Each button has a clear accessibilityLabel.",
                    developerNotes: "Always add accessibilityLabel to icon-only buttons.",
                    accessibilityAPIs: ["accessibilityLabel", "accessibilityHint"],
                    testingTips: ["Turn on VoiceOver", "Swipe through buttons"],
                    badCodeSnippet: "Button { } label: {\n    Image(systemName: \"cart\")\n}",
                    fixedCodeSnippet: "Button { } label: {\n    Image(systemName: \"cart\")\n}\n.accessibilityLabel(\"Cart\")"
                )
            )
        )
    }
}
