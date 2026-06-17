import SwiftUI

/// ❌ BAD: Star rating with individual star buttons — 5 separate VoiceOver elements.
struct BadStarRatingExample: View {
    @State private var rating = 3

    var body: some View {
        VStack(spacing: 16) {
            Text("Rate this recipe")
                .font(.headline)

            // ❌ Each star is a separate button — 5 swipes to reach them all
            HStack(spacing: 8) {
                ForEach(1...5, id: \.self) { star in
                    Button(action: { rating = star }) {
                        Image(systemName: star <= rating ? "star.fill" : "star")
                            .font(.title2)
                            .foregroundStyle(star <= rating ? .yellow : .gray)
                    }
                    // VoiceOver: "star.fill, button" × 3, then "star, button" × 2
                }
            }

            Text("Your rating: \(rating)/5")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview { BadStarRatingExample().padding() }
