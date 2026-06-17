import SwiftUI

/// ✅ FIXED: Tappable card wrapped in Button with combined accessibility.
struct FixedTappableCardExample: View {
    @State private var tapped = false

    var body: some View {
        VStack(spacing: 16) {
            // ✅ Proper Button — VoiceOver announces "button" trait
            Button(action: { tapped = true }) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("SwiftUI Basics")
                        .font(.headline)
                        .foregroundStyle(Color(.label))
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
            }
            .buttonStyle(.plain)
            // ✅ Group into single element with hint
            .accessibilityElement(children: .combine)
            .accessibilityHint("Opens course details")

            if tapped {
                Text("Card tapped!")
                    .font(.caption)
                    .foregroundStyle(.green)
            }
        }
    }
}

#Preview { FixedTappableCardExample().padding() }
