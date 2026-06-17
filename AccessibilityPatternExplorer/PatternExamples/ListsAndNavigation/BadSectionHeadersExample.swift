import SwiftUI

/// ❌ BAD: Custom section headers lack .isHeader trait.
///
/// VoiceOver's Headings rotor can't find them — "No headings found".
struct BadSectionHeadersExample: View {
    @State private var darkMode = false
    @State private var notifications = true
    @State private var autoLock = true

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // ❌ Styled as headline but missing .isHeader trait
            Text("Appearance")
                .font(.headline)
                .padding(.top, 8)
            Toggle("Dark Mode", isOn: $darkMode)
            Divider()

            Text("Notifications")
                .font(.headline)
                .padding(.top, 8)
            Toggle("Push Notifications", isOn: $notifications)
            Divider()

            Text("Security")
                .font(.headline)
                .padding(.top, 8)
            Toggle("Auto-Lock", isOn: $autoLock)
        }
    }
}

#Preview { BadSectionHeadersExample().padding() }
