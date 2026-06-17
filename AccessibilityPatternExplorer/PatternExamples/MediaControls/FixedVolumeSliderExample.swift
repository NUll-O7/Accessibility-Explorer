import SwiftUI

/// ✅ FIXED: Custom volume slider with full accessibility support.
///
/// VoiceOver reads: "Volume, 70 percent, adjustable".
/// Swipe up/down to increment/decrement by 10%.
struct FixedVolumeSliderExample: View {
    @State private var volume: Double = 70

    var body: some View {
        VStack(spacing: 16) {
            Text("Volume Control")
                .font(.headline)

            HStack(spacing: 12) {
                Image(systemName: "speaker.fill")
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)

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
                // ✅ Full accessibility support
                .accessibilityLabel("Volume")
                .accessibilityValue("\(Int(volume)) percent")
                .accessibilityAdjustableAction { direction in
                    switch direction {
                    case .increment:
                        volume = min(volume + 10, 100)
                    case .decrement:
                        volume = max(volume - 10, 0)
                    @unknown default: break
                    }
                }

                Image(systemName: "speaker.wave.3.fill")
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
            }

            Text("\(Int(volume))%")
                .font(.caption)
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
        }
    }
}

#Preview { FixedVolumeSliderExample().padding() }
