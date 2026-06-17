import SwiftUI

/// Semantic color definitions for the app.
///
/// All colors adapt automatically to Light/Dark Mode when using
/// SwiftUI's built-in semantic colors. Custom colors are defined
/// to maintain sufficient contrast in both appearances.
///
/// ## Accessibility Notes
/// - All text-on-background combinations meet WCAG AA (4.5:1 for body, 3:1 for large text).
/// - We use semantic names (not literal colors) so the palette is Dark Mode-aware.
/// - Avoid relying on color alone to convey meaning — pair with icons or text.
enum AppColors {
    // MARK: - Brand
    static let accent = Color.blue

    // MARK: - Backgrounds
    static let primaryBackground = Color(.systemBackground)
    static let secondaryBackground = Color(.secondarySystemBackground)
    static let tertiaryBackground = Color(.tertiarySystemBackground)
    static let groupedBackground = Color(.systemGroupedBackground)

    // MARK: - Text
    static let primaryText = Color(.label)
    static let secondaryText = Color(.secondaryLabel)
    static let tertiaryText = Color(.tertiaryLabel)

    // MARK: - Semantic
    static let success = Color.green
    static let warning = Color.orange
    static let error = Color.red
    static let info = Color.blue

    // MARK: - Pattern Demo
    /// Background for the "Bad" demo section.
    static let badBackground = Color.red.opacity(0.08)
    /// Background for the "Fixed" demo section.
    static let fixedBackground = Color.green.opacity(0.08)
    /// Border for the "Bad" demo section.
    static let badBorder = Color.red.opacity(0.3)
    /// Border for the "Fixed" demo section.
    static let fixedBorder = Color.green.opacity(0.3)

    // MARK: - Code Snippet
    static let codeBackground = Color(.secondarySystemBackground)
    static let codeBorder = Color(.separator)
}
