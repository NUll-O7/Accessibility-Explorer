import SwiftUI

/// ✅ FIXED: Play/pause button with dynamic labels and hints.
struct FixedPlayPauseExample: View {
    @State private var isPlaying = false
    @State private var progress: Double = 0.35

    var body: some View {
        VStack(spacing: 16) {
            Text("Now Playing")
                .font(.headline)
            Text("Midnight Jazz")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack(spacing: 32) {
                Button(action: {}) {
                    Image(systemName: "backward.fill")
                        .font(.title2)
                }
                // ✅ Clear label and hint
                .accessibilityLabel("Previous Track")
                .accessibilityHint("Plays the previous track")

                Button(action: { isPlaying.toggle() }) {
                    Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                        .font(.title)
                }
                // ✅ Dynamic label reflects available action
                .accessibilityLabel(isPlaying ? "Pause" : "Play")
                .accessibilityHint(
                    isPlaying ? "Pauses the current track" : "Resumes playback"
                )

                Button(action: {}) {
                    Image(systemName: "forward.fill")
                        .font(.title2)
                }
                .accessibilityLabel("Next Track")
                .accessibilityHint("Plays the next track")
            }

            ProgressView(value: progress)
                .tint(.blue)
                .accessibilityLabel("Playback progress")
                .accessibilityValue("\(Int(progress * 100)) percent")
        }
    }
}

#Preview { FixedPlayPauseExample().padding() }
