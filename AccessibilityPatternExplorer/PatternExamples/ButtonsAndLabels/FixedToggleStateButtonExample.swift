import SwiftUI

/// ✅ FIXED: Toggle state button with dynamic label and selected trait.
///
/// - Label changes: "Add to favorites" ↔ "Remove from favorites".
/// - `.isSelected` trait applied when favorited.
struct FixedToggleStateButtonExample: View {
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

                    Button(action: { toggleFavorite(index) }) {
                        Image(systemName: favorites.contains(index) ? "heart.fill" : "heart")
                            .foregroundStyle(favorites.contains(index) ? .red : .gray)
                    }
                    // ✅ Dynamic label describes the available ACTION
                    .accessibilityLabel(
                        favorites.contains(index)
                            ? "Remove \(recipes[index].name) from favorites"
                            : "Add \(recipes[index].name) to favorites"
                    )
                    // ✅ Selected trait when active
                    .accessibilityAddTraits(
                        favorites.contains(index) ? .isSelected : []
                    )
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

#Preview { FixedToggleStateButtonExample().padding() }
