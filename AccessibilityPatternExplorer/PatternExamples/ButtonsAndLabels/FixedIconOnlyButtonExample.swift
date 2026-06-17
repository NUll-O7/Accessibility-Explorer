import SwiftUI

/// ✅ FIXED: Icon-only buttons with proper accessibility labels and hints.
///
/// Each button has:
/// - `.accessibilityLabel()` describing its purpose (not the icon name).
/// - `.accessibilityHint()` explaining what happens when activated.
struct FixedIconOnlyButtonExample: View {
    @State private var tappedButton: String?

    var body: some View {
        VStack(spacing: 20) {
            Text("Toolbar Actions")
                .font(.headline)

            HStack(spacing: 24) {
                Button(action: { tappedButton = "cart" }) {
                    Image(systemName: "cart")
                        .font(.title2)
                }
                // ✅ Clear label describing the action, not the icon
                .accessibilityLabel("Shopping Cart")
                .accessibilityHint("Opens your shopping cart")

                Button(action: { tappedButton = "search" }) {
                    Image(systemName: "magnifyingglass")
                        .font(.title2)
                }
                .accessibilityLabel("Search")
                .accessibilityHint("Search for products")

                Button(action: { tappedButton = "bell" }) {
                    Image(systemName: "bell")
                        .font(.title2)
                }
                .accessibilityLabel("Notifications")
                .accessibilityHint("View your notifications")

                Button(action: { tappedButton = "gear" }) {
                    Image(systemName: "gearshape")
                        .font(.title2)
                }
                .accessibilityLabel("Settings")
                .accessibilityHint("Open app settings")
            }

            if let tappedButton {
                Text("Tapped: \(tappedButton)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview { FixedIconOnlyButtonExample().padding() }
