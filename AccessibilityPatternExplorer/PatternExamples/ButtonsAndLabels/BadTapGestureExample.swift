import SwiftUI

/// ❌ BAD: Using onTapGesture on Text instead of Button.
///
/// VoiceOver treats these as static text — no "button" announcement,
/// and double-tap activation may not work reliably.
struct BadTapGestureExample: View {
    @State private var message: String = "Tap a link below"

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Quick Links")
                .font(.headline)

            // ❌ Looks like links but uses onTapGesture — not buttons
            Text("View Profile")
                .foregroundStyle(.blue)
                .underline()
                .onTapGesture { message = "Profile tapped" }

            Text("Edit Settings")
                .foregroundStyle(.blue)
                .underline()
                .onTapGesture { message = "Settings tapped" }

            Text("Privacy Policy")
                .foregroundStyle(.blue)
                .underline()
                .onTapGesture { message = "Privacy tapped" }

            Text(message)
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.top, 4)
        }
    }
}

#Preview { BadTapGestureExample().padding() }
