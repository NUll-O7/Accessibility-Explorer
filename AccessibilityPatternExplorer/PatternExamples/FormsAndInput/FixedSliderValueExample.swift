import SwiftUI

/// ✅ FIXED: Slider with proper label, value labels, and accessibility value.
struct FixedSliderValueExample: View {
    @State private var brightness: Double = 75

    var body: some View {
        VStack(spacing: 16) {
            Text("Display Settings")
                .font(.headline)

            // ✅ Use Slider's built-in label and accessibilityValue
            Slider(value: $brightness, in: 0...100) {
                Text("Brightness")
            } minimumValueLabel: {
                Image(systemName: "sun.min")
                    .accessibilityHidden(true)
            } maximumValueLabel: {
                Image(systemName: "sun.max")
                    .accessibilityHidden(true)
            }
            .accessibilityValue("\(Int(brightness)) percent")
            // VoiceOver: "Brightness, 75 percent, adjustable"

            Text("\(Int(brightness))%")
                .font(.caption)
                .foregroundStyle(.secondary)
                .accessibilityHidden(true) // Redundant with slider value
        }
    }
}

#Preview { FixedSliderValueExample().padding() }
