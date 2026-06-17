import SwiftUI

/// ✅ FIXED: Section headers with .isHeader trait for Headings rotor.
struct FixedSectionHeadersExample: View {
    @State private var darkMode = false
    @State private var notifications = true
    @State private var autoLock = true

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Appearance")
                .font(.headline)
                .padding(.top, 8)
                // ✅ Header trait enables Headings rotor navigation
                .accessibilityAddTraits(.isHeader)
            Toggle("Dark Mode", isOn: $darkMode)
            Divider()

            Text("Notifications")
                .font(.headline)
                .padding(.top, 8)
                .accessibilityAddTraits(.isHeader)
            Toggle("Push Notifications", isOn: $notifications)
            Divider()

            Text("Security")
                .font(.headline)
                .padding(.top, 8)
                .accessibilityAddTraits(.isHeader)
            Toggle("Auto-Lock", isOn: $autoLock)
        }
    }
}

#Preview { FixedSectionHeadersExample().padding() }
