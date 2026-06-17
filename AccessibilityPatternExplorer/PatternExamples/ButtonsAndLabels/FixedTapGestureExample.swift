import SwiftUI

/// ✅ FIXED: Using proper Button views instead of onTapGesture.
///
/// VoiceOver correctly announces "button" and double-tap activates reliably.
struct FixedTapGestureExample: View {
    @State private var message: String = "Tap a link below"

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Quick Links")
                .font(.headline)

            // ✅ Proper Buttons — VoiceOver announces "button" trait
            Button("View Profile") {
                message = "Profile tapped"
            }

            Button("Edit Settings") {
                message = "Settings tapped"
            }

            Button("Privacy Policy") {
                message = "Privacy tapped"
            }

            Text(message)
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.top, 4)
        }
    }
}

#Preview { FixedTapGestureExample().padding() }
