import SwiftUI

/// ❌ BAD: HStack layout breaks at accessibility text sizes.
///
/// Fixed height and horizontal layout cause text truncation at AX sizes.
struct BadDynamicTypeExample: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Product List")
                .font(.headline)

            // ❌ Fixed height and HStack — breaks at AX sizes
            ForEach(products, id: \.name) { product in
                HStack {
                    Image(systemName: product.icon)
                        .frame(width: 24, height: 24)
                    Text(product.name)
                    Spacer()
                    Text(product.price)
                        .fontWeight(.semibold)
                }
                .frame(height: 44) // ❌ Fixed height clips large text
                .padding(.horizontal, 16)
                .background(Color(.tertiarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
        }
    }

    private let products = [
        (name: "Premium Wireless Headphones", price: "$299.99", icon: "headphones"),
        (name: "Ultra-Slim Laptop Stand", price: "$89.99", icon: "laptopcomputer"),
        (name: "Ergonomic Keyboard", price: "$149.99", icon: "keyboard"),
    ]
}

#Preview { BadDynamicTypeExample().padding() }
