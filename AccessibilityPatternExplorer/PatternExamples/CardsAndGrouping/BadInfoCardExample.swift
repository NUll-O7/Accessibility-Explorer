import SwiftUI

/// ❌ BAD: Card content is ungrouped — VoiceOver reads each element separately.
///
/// A product card with icon, title, price, and rating requires 4+ swipes to read.
/// In a list of cards, this creates a tedious experience.
struct BadInfoCardExample: View {
    var body: some View {
        VStack(spacing: 16) {
            ForEach(products, id: \.name) { product in
                // ❌ No grouping — each child is a separate VoiceOver element
                HStack(spacing: 12) {
                    Image(systemName: product.icon)
                        .font(.title2)
                        .foregroundStyle(.blue)
                        .frame(width: 44, height: 44)
                        .background(Color.blue.opacity(0.1))
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                    VStack(alignment: .leading, spacing: 4) {
                        Text(product.name)
                            .font(.body)
                            .fontWeight(.medium)
                        Text(product.price)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        HStack(spacing: 2) {
                            ForEach(0..<5) { i in
                                Image(systemName: i < product.stars ? "star.fill" : "star")
                                    .font(.caption2)
                                    .foregroundStyle(.yellow)
                            }
                        }
                    }
                }
                .padding()
                .background(Color(.tertiarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
    }

    private let products = [
        (name: "Wireless Headphones", price: "$79.99", icon: "headphones", stars: 4),
        (name: "Charging Cable", price: "$19.99", icon: "cable.connector", stars: 3),
    ]
}

#Preview { BadInfoCardExample().padding() }
