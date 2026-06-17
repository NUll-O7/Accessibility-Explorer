import SwiftUI

/// ❌ BAD: Progress indicator without accessible label or value.
///
/// VoiceOver reads "Progress" with no context about what's being tracked.
struct BadProgressExample: View {
    @State private var progress: Double = 0.65

    var body: some View {
        VStack(spacing: 16) {
            Text("Upload Status")
                .font(.headline)

            Image(systemName: "icloud.and.arrow.up.fill")
                .font(.largeTitle)
                .foregroundStyle(.blue)

            // ❌ No accessibilityLabel or accessibilityValue
            ProgressView(value: progress)
                .tint(.blue)

            Text("vacation_photos.zip")
                .font(.caption)
                .foregroundStyle(.secondary)

            Text("\(Int(progress * 100))% complete")
                .font(.subheadline)
        }
    }
}

#Preview { BadProgressExample().padding() }
