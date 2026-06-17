import SwiftUI

/// ❌ BAD: Play/pause button reads SF Symbol names instead of state.
struct BadPlayPauseExample: View {
    @State private var isPlaying = false
    @State private var progress: Double = 0.35

    var body: some View {
        VStack(spacing: 16) {
            Text("Now Playing")
                .font(.headline)
            Text("Midnight Jazz")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            // ❌ No accessibility labels — reads SF Symbol names
            HStack(spacing: 32) {
                Button(action: {}) {
                    Image(systemName: "backward.fill")
                        .font(.title2)
                }

                Button(action: { isPlaying.toggle() }) {
                    Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                        .font(.title)
                }

                Button(action: {}) {
                    Image(systemName: "forward.fill")
                        .font(.title2)
                }
            }
            // VoiceOver reads: "backward.fill" "pause.fill" "forward.fill"

            ProgressView(value: progress)
                .tint(.blue)
        }
    }
}

#Preview { BadPlayPauseExample().padding() }
