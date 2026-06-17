import SwiftUI

/// ❌ BAD: Slider without proper label and value description.
///
/// VoiceOver reads a percentage but doesn't know what the slider controls.
struct BadSliderValueExample: View {
    @State private var brightness: Double = 75

    var body: some View {
        VStack(spacing: 16) {
            Text("Display Settings")
                .font(.headline)

            // ❌ Slider label is a separate Text — not associated
            HStack {
                Text("Brightness")
                Slider(value: $brightness, in: 0...100)
                Text("\(Int(brightness))%")
                    .frame(width: 44)
            }
            // VoiceOver reads "53%" with no context about what this controls
        }
    }
}

#Preview { BadSliderValueExample().padding() }
