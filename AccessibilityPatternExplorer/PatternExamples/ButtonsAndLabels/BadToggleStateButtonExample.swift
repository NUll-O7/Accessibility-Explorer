import SwiftUI

/// ❌ BAD: Toggle state button doesn't communicate its current state.
///
/// The heart icon changes visually but VoiceOver just reads "heart, button"
/// or "heart.fill, button" — the user can't tell if the item is favorited.
struct BadToggleStateButtonExample: View {
    @State private var favorites: Set<Int> = []

    var body: some View {
        VStack(spacing: 12) {
            Text("My Recipes")
                .font(.headline)

            ForEach(0..<3) { index in
                HStack {
                    VStack(alignment: .leading) {
                        Text(recipes[index].name)
                            .font(.body)
                        Text(recipes[index].time)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    // ❌ No dynamic label — VoiceOver reads "heart.fill" or "heart"
                    Button(action: { toggleFavorite(index) }) {
                        Image(systemName: favorites.contains(index) ? "heart.fill" : "heart")
                            .foregroundStyle(favorites.contains(index) ? .red : .gray)
                    }
                }
                .padding(.vertical, 4)
            }
        }
    }

    private func toggleFavorite(_ index: Int) {
        if favorites.contains(index) {
            favorites.remove(index)
        } else {
            favorites.insert(index)
        }
    }

    private let recipes = [
        (name: "Pasta Carbonara", time: "25 min"),
        (name: "Caesar Salad", time: "15 min"),
        (name: "Chocolate Cake", time: "45 min"),
    ]
}

#Preview { BadToggleStateButtonExample().padding() }
