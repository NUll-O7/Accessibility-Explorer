import SwiftUI

/// ❌ BAD: Custom volume slider with no accessibility support.
///
/// VoiceOver can't interact with it — no label, value, or adjustable action.
struct BadVolumeSliderExample: View {
    @State private var volume: Double = 70

    var body: some View {
        VStack(spacing: 16) {
            Text("Volume Control")
                .font(.headline)

            HStack(spacing: 12) {
                Image(systemName: "speaker.fill")
                    .foregroundStyle(.secondary)

                // ❌ Custom slider — VoiceOver can't interact at all
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color(.systemGray4))
                            .frame(height: 8)
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.blue)
                            .frame(
                                width: geo.size.width * CGFloat(volume / 100),
                                height: 8
                            )
                    }
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { value in
                                volume = min(max(Double(value.location.x / geo.size.width) * 100, 0), 100)
                            }
                    )
                }
                .frame(height: 30)

                Image(systemName: "speaker.wave.3.fill")
                    .foregroundStyle(.secondary)
            }

            Text("\(Int(volume))%")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview { BadVolumeSliderExample().padding() }
