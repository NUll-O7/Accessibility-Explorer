import SwiftUI

/// ✅ FIXED: accessibilitySortPriority corrects the reading order.
///
/// Higher priority = read first. Title (3) → Description (2) → Price (1).
struct FixedFocusOrderExample: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Featured Products")
                .font(.headline)

            ForEach(products, id: \.name) { product in
                ZStack(alignment: .topTrailing) {
                    Text(product.price)
                        .font(.callout)
                        .fontWeight(.bold)
                        .foregroundStyle(.green)
                        .padding(8)
                        // ✅ Lowest priority — read last
                        .accessibilitySortPriority(1)

                    VStack(alignment: .leading, spacing: 4) {
                        Text(product.name)
                            .font(.body)
                            .fontWeight(.medium)
                            // ✅ Highest priority — read first
                            .accessibilitySortPriority(3)
                        Text(product.description)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .accessibilitySortPriority(2)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                }
                .background(Color(.tertiarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
    }

    private let products = [
        (name: "Smart Watch", description: "Heart rate, GPS, and more", price: "$399"),
        (name: "Fitness Band", description: "Track steps and sleep", price: "$49"),
    ]
}

#Preview { FixedFocusOrderExample().padding() }
