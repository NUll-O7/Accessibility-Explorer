import SwiftUI

/// ✅ FIXED: Card with custom accessibilityAction entries for each action.
///
/// Uses `.ignore` to provide a manual label, then adds custom actions
/// that appear in VoiceOver's Actions rotor (swipe up/down).
struct FixedCardWithActionsExample: View {
    @State private var message = ""

    var body: some View {
        VStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Meeting Notes")
                    .font(.headline)
                Text("Updated 2 hours ago")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text("Discussed project timeline and Q4 milestones with the team.")
                    .font(.subheadline)

                HStack(spacing: 12) {
                    Button("Share") { message = "Shared!" }
                    Button("Delete") { message = "Deleted!" }
                        .foregroundStyle(.red)
                }
                .font(.callout)
            }
            .padding()
            .background(Color(.tertiarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            // ✅ Use .ignore and provide manual label + custom actions
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Meeting Notes, updated 2 hours ago. Discussed project timeline and Q4 milestones.")
            .accessibilityAddTraits(.isButton)
            .accessibilityAction { message = "Opened!" }
            .accessibilityAction(named: "Share") { message = "Shared!" }
            .accessibilityAction(named: "Delete") { message = "Deleted!" }

            if !message.isEmpty {
                Text(message)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview { FixedCardWithActionsExample().padding() }
