import SwiftUI

/// Registry that maps pattern IDs to their live demo views.
///
/// This is the bridge between data (pattern JSON) and presentation
/// (SwiftUI example views). When the detail screen needs to render
/// the "Bad" or "Fixed" demo for a pattern, it calls
/// `PatternExampleRegistry.badView(for:)` or `fixedView(for:)`.
///
/// ## Adding a New Pattern
/// 1. Create `BadXxxExample.swift` and `FixedXxxExample.swift` in the appropriate folder.
/// 2. Add the pattern's ID to `patterns.json`.
/// 3. Add a case mapping here in `badView(for:)` and `fixedView(for:)`.
enum PatternExampleRegistry {

    /// Returns the "Bad" (inaccessible) demo view for the given pattern ID.
    @ViewBuilder
    static func badView(for patternId: String) -> some View {
        switch patternId {
        // MARK: - Buttons & Labels
        case "buttons-icon-only":
            BadIconOnlyButtonExample()
        case "buttons-decorative-images":
            BadDecorativeImagesExample()
        case "buttons-toggle-state":
            BadToggleStateButtonExample()
        case "buttons-tap-gesture":
            BadTapGestureExample()

        // MARK: - Cards & Grouping
        case "cards-info-card":
            BadInfoCardExample()
        case "cards-tappable":
            BadTappableCardExample()
        case "cards-with-actions":
            BadCardWithActionsExample()

        // MARK: - Forms & Input
        case "forms-text-field-labels":
            BadTextFieldLabelsExample()
        case "forms-slider-value":
            BadSliderValueExample()
        case "forms-validation-errors":
            BadFormValidationExample()
        case "forms-dynamic-type":
            BadDynamicTypeExample()

        // MARK: - Lists & Navigation
        case "lists-with-actions":
            BadListWithActionsExample()
        case "lists-focus-order":
            BadFocusOrderExample()
        case "lists-section-headers":
            BadSectionHeadersExample()

        // MARK: - Media Controls
        case "media-play-pause":
            BadPlayPauseExample()
        case "media-progress":
            BadProgressExample()
        case "media-volume-slider":
            BadVolumeSliderExample()

        // MARK: - Custom Controls
        case "custom-star-rating":
            BadStarRatingExample()
        case "custom-toggle":
            BadCustomToggleExample()
        case "custom-stepper":
            BadCustomStepperExample()

        default:
            ContentUnavailableView(
                "Example Not Found",
                systemImage: "questionmark.circle",
                description: Text("No demo available for pattern '\(patternId)'.")
            )
        }
    }

    /// Returns the "Fixed" (accessible) demo view for the given pattern ID.
    @ViewBuilder
    static func fixedView(for patternId: String) -> some View {
        switch patternId {
        // MARK: - Buttons & Labels
        case "buttons-icon-only":
            FixedIconOnlyButtonExample()
        case "buttons-decorative-images":
            FixedDecorativeImagesExample()
        case "buttons-toggle-state":
            FixedToggleStateButtonExample()
        case "buttons-tap-gesture":
            FixedTapGestureExample()

        // MARK: - Cards & Grouping
        case "cards-info-card":
            FixedInfoCardExample()
        case "cards-tappable":
            FixedTappableCardExample()
        case "cards-with-actions":
            FixedCardWithActionsExample()

        // MARK: - Forms & Input
        case "forms-text-field-labels":
            FixedTextFieldLabelsExample()
        case "forms-slider-value":
            FixedSliderValueExample()
        case "forms-validation-errors":
            FixedFormValidationExample()
        case "forms-dynamic-type":
            FixedDynamicTypeExample()

        // MARK: - Lists & Navigation
        case "lists-with-actions":
            FixedListWithActionsExample()
        case "lists-focus-order":
            FixedFocusOrderExample()
        case "lists-section-headers":
            FixedSectionHeadersExample()

        // MARK: - Media Controls
        case "media-play-pause":
            FixedPlayPauseExample()
        case "media-progress":
            FixedProgressExample()
        case "media-volume-slider":
            FixedVolumeSliderExample()

        // MARK: - Custom Controls
        case "custom-star-rating":
            FixedStarRatingExample()
        case "custom-toggle":
            FixedCustomToggleExample()
        case "custom-stepper":
            FixedCustomStepperExample()

        default:
            ContentUnavailableView(
                "Example Not Found",
                systemImage: "questionmark.circle",
                description: Text("No demo available for pattern '\(patternId)'.")
            )
        }
    }
}
