import Foundation
@testable import AccessibilityPatternExplorer

/// Mock implementation of PatternRepositoryProtocol for unit testing.
///
/// Returns a configurable `Result` so tests can simulate success and failure.
final class MockPatternRepository: PatternRepositoryProtocol, @unchecked Sendable {
    let result: Result<[Pattern], Error>

    init(result: Result<[Pattern], Error>) {
        self.result = result
    }

    func loadAllPatterns() async throws -> [Pattern] {
        try result.get()
    }

    // MARK: - Sample Data

    static let samplePatterns: [Pattern] = [
        Pattern(
            id: "buttons-icon-only",
            title: "Icon-Only Buttons",
            category: .buttonsAndLabels,
            difficulty: .beginner,
            shortDescription: "Icon buttons without labels are invisible to VoiceOver.",
            badDescription: "No accessibilityLabel on icon buttons.",
            fixedDescription: "Each button has a clear accessibilityLabel.",
            developerNotes: "Always add accessibilityLabel to icon-only buttons.",
            accessibilityAPIs: ["accessibilityLabel", "accessibilityHint"],
            testingTips: ["Turn on VoiceOver", "Swipe through buttons"],
            badCodeSnippet: "Button { } label: { Image(systemName: \"cart\") }",
            fixedCodeSnippet: "Button { } label: { Image(systemName: \"cart\") }\n.accessibilityLabel(\"Cart\")"
        ),
        Pattern(
            id: "cards-info-card",
            title: "Information Card",
            category: .cardsAndGrouping,
            difficulty: .intermediate,
            shortDescription: "Ungrouped card content requires excessive VoiceOver swipes.",
            badDescription: "Card children are separate VoiceOver elements.",
            fixedDescription: "Card uses .combine to group content.",
            developerNotes: "Use .combine for logical groupings.",
            accessibilityAPIs: ["accessibilityElement(children: .combine)"],
            testingTips: ["Count swipes needed per card"],
            badCodeSnippet: "HStack { Text(\"Title\"); Text(\"Price\") }",
            fixedCodeSnippet: "HStack { ... }.accessibilityElement(children: .combine)"
        ),
        Pattern(
            id: "custom-star-rating",
            title: "Star Rating",
            category: .customControls,
            difficulty: .advanced,
            shortDescription: "Custom rating controls need full accessibility support.",
            badDescription: "5 separate star buttons.",
            fixedDescription: "Single adjustable element.",
            developerNotes: "Use adjustableAction for custom controls.",
            accessibilityAPIs: ["accessibilityAdjustableAction", "accessibilityValue"],
            testingTips: ["Swipe up/down to adjust"],
            badCodeSnippet: "ForEach(1...5) { Button(\"star\") {} }",
            fixedCodeSnippet: "HStack { ... }\n.accessibilityElement(children: .ignore)\n.accessibilityAdjustableAction { ... }"
        ),
    ]
}
