import SwiftUI

/// ✅ FIXED: Layout adapts for accessibility text sizes.
///
/// Uses `@Environment(\.dynamicTypeSize)` to switch from HStack to VStack
/// at accessibility sizes. `@ScaledMetric` scales dimensions with text.
struct FixedDynamicTypeExample: View {
    // ✅ Detect current Dynamic Type size
    @Environment(\.dynamicTypeSize) private var typeSize
    // ✅ Scale dimensions with text size
    @ScaledMetric(relativeTo: .body) private var iconSize: CGFloat = 24

    var body: some View {
        VStack(spacing: 16) {
            Text("Product List")
                .font(.headline)

            ForEach(products, id: \.name) { product in
                // ✅ Switch layout at accessibility sizes
                let layout = typeSize.isAccessibilitySize
                    ? AnyLayout(VStackLayout(alignment: .leading, spacing: 4))
                    : AnyLayout(HStackLayout())

                layout {
                    Image(systemName: product.icon)
                        .frame(width: iconSize, height: iconSize)
                    Text(product.name)
                    if !typeSize.isAccessibilitySize { Spacer() }
                    Text(product.price)
                        .fontWeight(.semibold)
                }
                // ✅ No fixed height — content determines size
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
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

#Preview { FixedDynamicTypeExample().padding() }
