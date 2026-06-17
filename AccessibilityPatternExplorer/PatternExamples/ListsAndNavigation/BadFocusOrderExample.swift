import SwiftUI

/// ❌ BAD: ZStack layout causes VoiceOver to read in code order, not visual order.
///
/// Price is read before title because it comes first in the code.
struct BadFocusOrderExample: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Featured Products")
                .font(.headline)

            ForEach(products, id: \.name) { product in
                // ❌ ZStack: VoiceOver reads in code order — price first!
                ZStack(alignment: .topTrailing) {
                    Text(product.price)
                        .font(.callout)
                        .fontWeight(.bold)
                        .foregroundStyle(.green)
                        .padding(8)

                    VStack(alignment: .leading, spacing: 4) {
                        Text(product.name)
                            .font(.body)
                            .fontWeight(.medium)
                        Text(product.description)
                            .font(.caption)
                            .foregroundStyle(.secondary)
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

#Preview { BadFocusOrderExample().padding() }
