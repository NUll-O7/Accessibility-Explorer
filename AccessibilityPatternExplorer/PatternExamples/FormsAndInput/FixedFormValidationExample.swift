import SwiftUI

/// ✅ FIXED: Form validation with @AccessibilityFocusState moving focus to errors.
///
/// When validation fails, VoiceOver focus jumps to the first error message.
struct FixedFormValidationExample: View {
    @State private var name = ""
    @State private var email = ""
    @State private var showNameError = false
    @State private var showEmailError = false

    // ✅ Accessibility focus state to move VoiceOver focus
    @AccessibilityFocusState private var focusedError: FormField?

    enum FormField { case name, email }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Create Account")
                .font(.headline)

            TextField("Name", text: $name)
                .textFieldStyle(.roundedBorder)
                .accessibilityLabel("Name")

            if showNameError {
                Text("Name is required")
                    .font(.caption)
                    .foregroundStyle(.red)
                    // ✅ Focus target for VoiceOver
                    .accessibilityFocused($focusedError, equals: .name)
            }

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)
                .accessibilityLabel("Email")

            if showEmailError {
                Text("Valid email is required")
                    .font(.caption)
                    .foregroundStyle(.red)
                    .accessibilityFocused($focusedError, equals: .email)
            }

            Button("Create Account") {
                showNameError = name.isEmpty
                showEmailError = email.isEmpty || !email.contains("@")

                // ✅ Move VoiceOver focus to the first error
                if name.isEmpty {
                    focusedError = .name
                } else if email.isEmpty || !email.contains("@") {
                    focusedError = .email
                }
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

#Preview { FixedFormValidationExample().padding() }
