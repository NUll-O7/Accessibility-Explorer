import SwiftUI

/// Spacing constants used throughout the app.
///
/// Centralized spacing ensures visual consistency and makes it easy
/// to adjust the entire app's density.
///
/// For dimensions that should scale with Dynamic Type, use `@ScaledMetric`
/// in your views rather than these fixed values.
enum AppSpacing {
    /// 4pt — hairline spacing.
    static let xxs: CGFloat = 4
    /// 8pt — tight spacing between related elements.
    static let xs: CGFloat = 8
    /// 12pt — compact spacing.
    static let sm: CGFloat = 12
    /// 16pt — standard spacing (most common).
    static let md: CGFloat = 16
    /// 20pt — comfortable spacing between sections.
    static let lg: CGFloat = 20
    /// 24pt — generous spacing.
    static let xl: CGFloat = 24
    /// 32pt — section-level spacing.
    static let xxl: CGFloat = 32

    /// Standard corner radius for cards and containers.
    static let cornerRadius: CGFloat = 12
    /// Smaller corner radius for badges and tags.
    static let cornerRadiusSmall: CGFloat = 8
}
