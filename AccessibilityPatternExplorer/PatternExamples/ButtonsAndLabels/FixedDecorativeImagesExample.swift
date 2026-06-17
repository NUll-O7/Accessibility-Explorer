import SwiftUI

/// ✅ FIXED: Decorative images hidden; informative images properly labeled.
///
/// - Decorative gradient is hidden with `.accessibilityHidden(true)`.
/// - Informative chart image has a descriptive `.accessibilityLabel()`.
struct FixedDecorativeImagesExample: View {
    var body: some View {
        VStack(spacing: 16) {
            ZStack {
                // ✅ Decorative background hidden from VoiceOver
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            colors: [.blue.opacity(0.2), .purple.opacity(0.2)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: 80)
                    .accessibilityHidden(true)

                Text("Dashboard")
                    .font(.title3)
                    .fontWeight(.semibold)
            }

            // ✅ Informative chart with descriptive label
            HStack(spacing: 12) {
                Image(systemName: "chart.bar.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.green)
                    .accessibilityLabel("Revenue chart showing 20 percent growth in Q3 2024")

                VStack(alignment: .leading) {
                    Text("Revenue Growth")
                        .font(.headline)
                    Text("Q3 2024")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .accessibilityElement(children: .combine)
        }
    }
}

#Preview { FixedDecorativeImagesExample().padding() }
