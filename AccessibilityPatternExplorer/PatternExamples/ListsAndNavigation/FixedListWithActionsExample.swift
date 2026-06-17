import SwiftUI

/// ✅ FIXED: List uses .swipeActions which integrates with VoiceOver.
struct FixedListWithActionsExample: View {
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

            List {
                ForEach(emails, id: \.self) { email in
                    HStack {
                        Image(systemName: "envelope.fill")
                            .foregroundStyle(.blue)
                        Text(email)
                    }
                    // ✅ .swipeActions auto-integrates with VoiceOver Actions rotor
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        Button(role: .destructive) {
                            emails.removeAll { $0 == email }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                    .swipeActions(edge: .leading) {
                        Button {
                            // Archive action
                        } label: {
                            Label("Archive", systemImage: "archivebox")
                        }
                        .tint(.blue)
                    }
                }
            }
            .listStyle(.plain)
            .frame(height: 220)
        }
    }
}

#Preview { FixedListWithActionsExample().padding() }
