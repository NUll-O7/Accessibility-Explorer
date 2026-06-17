import SwiftUI

/// A card component displaying a pattern's summary in the catalog.
///
/// ## Accessibility
/// - Uses `.accessibilityElement(children: .combine)` to group all content
///   into a single VoiceOver element, reducing swipe count.
/// - VoiceOver reads: title, category, difficulty, and short description.
struct PatternCardView: View {
    let pattern: Pattern

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            // Top row: category icon + title
            HStack(spacing: AppSpacing.xs) {
                Image(systemName: pattern.category.iconName)
                    .font(.callout)
                    .foregroundStyle(pattern.category.color)
                    .frame(width: 24, height: 24)

                Text(pattern.title)
                    .font(AppTypography.headline)
                    .foregroundStyle(AppColors.primaryText)
                    .lineLimit(2)

                Spacer()

                // Chevron indicating navigation
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(AppColors.tertiaryText)
            }

            // Difficulty badge
            DifficultyBadge(difficulty: pattern.difficulty)

            // Short description
            Text(pattern.shortDescription)
                .font(AppTypography.subheadline)
                .foregroundStyle(AppColors.secondaryText)
                .lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(AppSpacing.md)
        .background(
            RoundedRectangle(cornerRadius: AppSpacing.cornerRadius)
                .fill(AppColors.secondaryBackground)
        )
        // Accessibility: combine into single element
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
    }
}

// MARK: - Preview

#Preview {
    VStack(spacing: 16) {
        PatternCardView(
            pattern: Pattern(
                id: "preview-1",
                title: "Icon-Only Buttons",
                category: .buttonsAndLabels,
                difficulty: .beginner,
                shortDescription: "Icon buttons without labels are invisible to VoiceOver users.",
                badDescription: "", fixedDescription: "",
                developerNotes: "",
                accessibilityAPIs: [], testingTips: [],
                badCodeSnippet: "", fixedCodeSnippet: ""
            )
        )
        PatternCardView(
            pattern: Pattern(
                id: "preview-2",
                title: "Star Rating Control",
                category: .customControls,
                difficulty: .advanced,
                shortDescription: "Custom rating controls need complete accessibility: value, label, and adjustable action.",
                badDescription: "", fixedDescription: "",
                developerNotes: "",
                accessibilityAPIs: [], testingTips: [],
                badCodeSnippet: "", fixedCodeSnippet: ""
            )
        )
    }
    .padding()
}
