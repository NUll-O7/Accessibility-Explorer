import SwiftUI

/// ❌ BAD: Decorative images are not hidden; informative images lack labels.
///
/// VoiceOver announces the decorative background ("image") adding noise,
/// and the informative chart has no description — useless for blind users.
struct BadDecorativeImagesExample: View {
    var body: some View {
        VStack(spacing: 16) {
            // ❌ Decorative background is NOT hidden from VoiceOver
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            colors: [.blue.opacity(0.2), .purple.opacity(0.2)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: 80)
                    // ❌ This decorative element clutters VoiceOver

                Text("Dashboard")
                    .font(.title3)
                    .fontWeight(.semibold)
            }

            // ❌ Informative chart has no accessibility label
            HStack(spacing: 12) {
                Image(systemName: "chart.bar.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.green)
                    // ❌ VoiceOver reads "chart.bar.fill, image" — meaningless

                VStack(alignment: .leading) {
                    Text("Revenue Growth")
                        .font(.headline)
                    Text("Q3 2024")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

#Preview { BadDecorativeImagesExample().padding() }
