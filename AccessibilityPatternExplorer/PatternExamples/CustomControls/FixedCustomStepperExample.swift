import SwiftUI

/// ✅ FIXED: Custom stepper as a single adjustable accessible element.
///
/// VoiceOver reads: "Quantity, 2, adjustable".
/// Swipe up to increment, down to decrement.
struct FixedCustomStepperExample: View {
    @State private var quantity = 2

    var body: some View {
        VStack(spacing: 16) {
            Text("Order Quantity")
                .font(.headline)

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
            // ✅ Group as single adjustable element
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Quantity")
            .accessibilityValue("\(quantity)")
            .accessibilityAdjustableAction { direction in
                switch direction {
                case .increment:
                    quantity += 1
                case .decrement:
                    quantity = max(0, quantity - 1)
                @unknown default: break
                }
            }
            .accessibilityHint("Swipe up or down to change quantity")
            // VoiceOver: "Quantity, 2, adjustable"
        }
    }
}

#Preview { FixedCustomStepperExample().padding() }
