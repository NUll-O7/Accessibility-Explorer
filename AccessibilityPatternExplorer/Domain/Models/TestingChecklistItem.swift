import Foundation

/// A single item in the accessibility testing checklist.
///
/// Used on the Testing Checklist screen to guide users through
/// verifying accessibility with various iOS assistive technologies.
struct TestingChecklistItem: Identifiable, Hashable {
    let id: String
    let title: String
    let description: String
    let category: TestingCategory
    var isCompleted: Bool

    /// Categories of accessibility testing methods.
    enum TestingCategory: String, CaseIterable, Identifiable {
        case voiceOver
        case dynamicType
        case colorAndContrast
        case motionAndAnimations
        case switchControl

        var id: String { rawValue }

        var displayName: String {
            switch self {
            case .voiceOver:           return "VoiceOver"
            case .dynamicType:         return "Dynamic Type"
            case .colorAndContrast:    return "Color & Contrast"
            case .motionAndAnimations: return "Motion & Animations"
            case .switchControl:       return "Switch Control"
            }
        }

        var iconName: String {
            switch self {
            case .voiceOver:           return "speaker.wave.3"
            case .dynamicType:         return "textformat.size"
            case .colorAndContrast:    return "circle.lefthalf.filled"
            case .motionAndAnimations: return "figure.walk"
            case .switchControl:       return "switch.2"
            }
        }
    }
}
