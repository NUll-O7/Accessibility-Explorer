import SwiftUI

/// ❌ BAD: Custom stepper with separate buttons — 3 individual VoiceOver elements.
///
/// VoiceOver reads "minus, button", "2", "plus, button" separately
/// with no grouped context about what the stepper controls.
struct BadCustomStepperExample: View {
    @State private var quantity = 2

    var body: some View {
        VStack(spacing: 16) {
            Text("Order Quantity")
                .font(.headline)

            // ❌ Three separate VoiceOver elements
            HStack(spacing: 16) {
                Button("−") { if quantity > 0 { quantity -= 1 } }
                    .font(.title2)
                    .frame(width: 44, height: 44)
                    .background(Color(.systemGray5))
                    .clipShape(Circle())

                Text("\(quantity)")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .frame(width: 44)

                Button("+") { quantity += 1 }
                    .font(.title2)
                    .frame(width: 44, height: 44)
                    .background(Color(.systemGray5))
                    .clipShape(Circle())
            }
            // VoiceOver: "−, button" → "2" → "+, button" (3 swipes)
        }
    }
}

#Preview { BadCustomStepperExample().padding() }
