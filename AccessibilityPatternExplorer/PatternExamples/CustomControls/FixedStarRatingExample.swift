import SwiftUI

/// ✅ FIXED: Star rating as a single adjustable accessible element.
///
/// VoiceOver reads: "Rating, 3 out of 5 stars, adjustable".
/// Swipe up to increment, down to decrement.
struct FixedStarRatingExample: View {
    @State private var rating = 3

    var body: some View {
        VStack(spacing: 16) {
            Text("Rate this recipe")
                .font(.headline)

            HStack(spacing: 8) {
                ForEach(1...5, id: \.self) { star in
                    Image(systemName: star <= rating ? "star.fill" : "star")
                        .font(.title2)
                        .foregroundStyle(star <= rating ? .yellow : .gray)
                        .onTapGesture { rating = star }
                }
            }
            // ✅ Single accessible element with full semantics
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Rating")
            .accessibilityValue("\(rating) out of 5 stars")
            .accessibilityAdjustableAction { direction in
                switch direction {
                case .increment:
                    rating = min(rating + 1, 5)
                case .decrement:
                    rating = max(rating - 1, 1)
                @unknown default: break
                }
            }
            .accessibilityHint("Swipe up or down to adjust rating")

            Text("Your rating: \(rating)/5")
                .font(.caption)
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
        }
    }
}

#Preview { FixedStarRatingExample().padding() }
