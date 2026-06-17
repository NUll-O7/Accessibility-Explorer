import SwiftUI

/// Typography system using Dynamic Type.
///
/// **Every** text style in this app uses Apple's built-in text styles,
/// which automatically scale with the user's Dynamic Type setting.
///
/// ## Accessibility Notes
/// - Never use fixed `Font.system(size:)` for user-facing text.
/// - Use `@ScaledMetric` for dimensions that should scale with text (padding, icons).
/// - Use `.dynamicTypeSize` environment value to adapt layouts at large sizes.
enum AppTypography {
    // MARK: - Headings
    static let largeTitle = Font.largeTitle.weight(.bold)
    static let title = Font.title2.weight(.semibold)
    static let title3 = Font.title3.weight(.semibold)
    static let headline = Font.headline
    static let subheadline = Font.subheadline

    // MARK: - Body
    static let body = Font.body
    static let callout = Font.callout
    static let footnote = Font.footnote
    static let caption = Font.caption
    static let caption2 = Font.caption2

    // MARK: - Code
    /// Monospaced font for code snippets. Still scales with Dynamic Type.
    static let code = Font.system(.callout, design: .monospaced)
    static let codeSmall = Font.system(.caption, design: .monospaced)
}
