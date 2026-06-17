import Foundation

/// Represents a single accessibility pattern example.
///
/// Each pattern demonstrates a common SwiftUI accessibility mistake ("bad")
/// and its corrected implementation ("fixed"), with explanations and
/// code snippets for educational purposes.
///
/// ## Design Decisions
/// - `Identifiable` + `Hashable` for use in SwiftUI `List`/`ForEach` and `NavigationStack`.
/// - `Codable` for JSON deserialization from the bundled `patterns.json`.
/// - All properties are `let` — patterns are immutable reference data.
struct Pattern: Identifiable, Codable, Hashable {

    /// Unique identifier, e.g., `"buttons-icon-only"`.
    let id: String

    /// Human-readable title, e.g., `"Icon-Only Buttons"`.
    let title: String

    /// Which category this pattern belongs to.
    let category: PatternCategory

    /// Skill level required to understand and apply this pattern.
    let difficulty: Difficulty

    /// One-line summary shown on the catalog card.
    let shortDescription: String

    /// Explanation of what's wrong in the "Bad" version.
    let badDescription: String

    /// Explanation of what's improved in the "Fixed" version.
    let fixedDescription: String

    /// Tips and best practices for developers.
    let developerNotes: String

    /// Names of SwiftUI accessibility APIs used in the fix,
    /// e.g., `["accessibilityLabel", "accessibilityAddTraits"]`.
    let accessibilityAPIs: [String]

    /// Step-by-step instructions for testing with VoiceOver / Dynamic Type.
    let testingTips: [String]

    /// Code snippet showing the bad implementation.
    let badCodeSnippet: String

    /// Code snippet showing the fixed implementation.
    let fixedCodeSnippet: String
}
