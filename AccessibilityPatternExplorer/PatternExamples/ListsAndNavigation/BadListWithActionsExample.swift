import SwiftUI

/// ❌ BAD: List uses custom gesture for delete — invisible to VoiceOver.
struct BadListWithActionsExample: View {
    @State private var emails = [
        "Team standup at 10am",
        "Project deadline reminder",
        "Design review feedback",
        "Weekly metrics report",
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Inbox")
                .font(.headline)

            ForEach(emails, id: \.self) { email in
                HStack {
                    Image(systemName: "envelope.fill")
                        .foregroundStyle(.blue)
                    Text(email)
                        .font(.body)
                    Spacer()
                }
                .padding(12)
                .background(Color(.tertiarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 8))
                // ❌ Custom gesture — completely invisible to VoiceOver
                .gesture(
                    DragGesture(minimumDistance: 50)
                        .onEnded { _ in
                            emails.removeAll { $0 == email }
                        }
                )
            }
        }
    }
}

#Preview { BadListWithActionsExample().padding() }
