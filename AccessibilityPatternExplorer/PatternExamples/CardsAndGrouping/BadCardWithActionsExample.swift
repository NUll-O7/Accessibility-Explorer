import SwiftUI

/// ❌ BAD: Card with action buttons that become unreachable when grouped.
///
/// When `.accessibilityElement(children: .combine)` is used, internal
/// Share and Delete buttons are swallowed — VoiceOver can't reach them.
struct BadCardWithActionsExample: View {
    @State private var message = ""

    var body: some View {
        VStack(spacing: 12) {
            // ❌ .combine hides the inner buttons from VoiceOver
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
            .accessibilityElement(children: .combine)
            // ❌ Share and Delete are unreachable!

            if !message.isEmpty {
                Text(message)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview { BadCardWithActionsExample().padding() }
