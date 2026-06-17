import SwiftUI

/// A small capsule-shaped badge showing a difficulty level.
///
/// Colors and icons are driven by the `Difficulty` enum.
struct DifficultyBadge: View {
    let difficulty: Difficulty

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: difficulty.iconName)
                .font(.system(size: 10))
            Text(difficulty.displayName)
                .font(AppTypography.caption2)
                .fontWeight(.medium)
        }
        .foregroundStyle(difficulty.color)
        .padding(.horizontal, AppSpacing.xs)
        .padding(.vertical, AppSpacing.xxs)
        .background(
            Capsule()
                .fill(difficulty.color.opacity(0.12))
        )
        // Not a separate accessible element — parent handles accessibility.
    }
}

// MARK: - Preview

#Preview {
    HStack(spacing: 12) {
        DifficultyBadge(difficulty: .beginner)
        DifficultyBadge(difficulty: .intermediate)
        DifficultyBadge(difficulty: .advanced)
    }
    .padding()
}
