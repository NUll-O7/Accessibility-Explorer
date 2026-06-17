import SwiftUI

/// ✅ FIXED: Custom toggle with accessibilityRepresentation.
///
/// Uses a native Toggle as the accessibility representation, giving
/// VoiceOver the correct traits and state automatically.
struct FixedCustomToggleExample: View {
    @State private var isEnabled = false

    var body: some View {
        VStack(spacing: 16) {
            Text("Notification Settings")
                .font(.headline)

            HStack {
                Text("Push Notifications")
                Spacer()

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
                    // ✅ Replace accessibility tree with a native Toggle
                    .accessibilityRepresentation {
                        Toggle("Push Notifications", isOn: $isEnabled)
                    }
                    // VoiceOver: "Push Notifications, switch button, off"
            }
        }
    }
}

#Preview { FixedCustomToggleExample().padding() }
