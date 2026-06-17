import SwiftUI

/// ✅ FIXED: Progress indicator with descriptive label and value.
///
/// VoiceOver reads: "Uploading vacation photos, 65 percent complete".
struct FixedProgressExample: View {
    @State private var progress: Double = 0.65

    var body: some View {
        VStack(spacing: 16) {
            Text("Upload Status")
                .font(.headline)

            Image(systemName: "icloud.and.arrow.up.fill")
                .font(.largeTitle)
                .foregroundStyle(.blue)
                .accessibilityHidden(true) // Decorative

            ProgressView(value: progress)
                .tint(.blue)
                // ✅ Descriptive label and human-readable value
                .accessibilityLabel("Uploading vacation photos")
                .accessibilityValue("\(Int(progress * 100)) percent complete")

            Text("vacation_photos.zip")
                .font(.caption)
                .foregroundStyle(.secondary)

            Text("\(Int(progress * 100))% complete")
                .font(.subheadline)
                .accessibilityHidden(true) // Redundant with progress value
        }
    }
}

#Preview { FixedProgressExample().padding() }
