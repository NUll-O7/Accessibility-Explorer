import SwiftUI

/// ❌ BAD: Icon-only buttons without accessibility labels.
///
/// VoiceOver reads the raw SF Symbol names ("cart, button", "magnifyingglass, button")
/// which are confusing and meaningless to screen reader users.
struct BadIconOnlyButtonExample: View {
    @State private var tappedButton: String?

    var body: some View {
        VStack(spacing: 20) {
            Text("Toolbar Actions")
                .font(.headline)

            // ❌ No accessibilityLabel on any button
            // VoiceOver reads SF Symbol names instead of meaningful actions
            HStack(spacing: 24) {
                Button(action: { tappedButton = "cart" }) {
                    Image(systemName: "cart")
                        .font(.title2)
                }

                Button(action: { tappedButton = "search" }) {
                    Image(systemName: "magnifyingglass")
                        .font(.title2)
                }

                Button(action: { tappedButton = "bell" }) {
                    Image(systemName: "bell")
                        .font(.title2)
                }

                Button(action: { tappedButton = "gear" }) {
                    Image(systemName: "gearshape")
                        .font(.title2)
                }
            }

            if let tappedButton {
                Text("Tapped: \(tappedButton)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview { BadIconOnlyButtonExample().padding() }
