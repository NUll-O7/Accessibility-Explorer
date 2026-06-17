import SwiftUI

/// ❌ BAD: Custom toggle with no accessibility traits or state.
///
/// VoiceOver can't tell it's a toggle, what it controls, or its current state.
struct BadCustomToggleExample: View {
    @State private var isEnabled = false

    var body: some View {
        VStack(spacing: 16) {
            Text("Notification Settings")
                .font(.headline)

            HStack {
                Text("Push Notifications")
                Spacer()

                // ❌ Custom toggle — no accessibility info
                Capsule()
                    .fill(isEnabled ? Color.green : Color(.systemGray4))
                    .frame(width: 50, height: 30)
                    .overlay(
                        Circle()
                            .fill(.white)
                            .frame(width: 26, height: 26)
                            .offset(x: isEnabled ? 10 : -10)
                    )
                    .onTapGesture {
                        withAnimation(.spring(duration: 0.2)) {
                            isEnabled.toggle()
                        }
                    }
                // VoiceOver: no trait, no state, no label
            }
        }
    }
}

#Preview { BadCustomToggleExample().padding() }
