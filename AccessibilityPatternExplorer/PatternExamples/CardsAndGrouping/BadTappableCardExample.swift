import SwiftUI

/// ❌ BAD: A tappable card uses onTapGesture — VoiceOver can't discover it's interactive.
struct BadTappableCardExample: View {
    @State private var tapped = false

    var body: some View {
        VStack(spacing: 16) {
            // ❌ onTapGesture — no button trait for VoiceOver
            VStack(alignment: .leading, spacing: 8) {
                Text("SwiftUI Basics")
                    .font(.headline)
                Text("Learn the fundamentals of building UIs")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                HStack {
                    Image(systemName: "play.circle.fill")
                        .foregroundStyle(.blue)
                    Text("12 lessons")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.tertiarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .onTapGesture { tapped = true }

            if tapped {
                Text("Card tapped!")
                    .font(.caption)
                    .foregroundStyle(.green)
            }
        }
    }
}

#Preview { BadTappableCardExample().padding() }
