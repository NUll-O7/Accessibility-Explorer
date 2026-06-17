import SwiftUI

/// ❌ BAD: Form validation error appears visually but VoiceOver focus doesn't move to it.
///
/// The user keeps tapping Submit without knowing an error appeared.
struct BadFormValidationExample: View {
    @State private var name = ""
    @State private var email = ""
    @State private var showNameError = false
    @State private var showEmailError = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Create Account")
                .font(.headline)

            TextField("Name", text: $name)
                .textFieldStyle(.roundedBorder)

            // ❌ Error appears but VoiceOver stays on Submit
            if showNameError {
                Text("Name is required")
                    .font(.caption)
                    .foregroundStyle(.red)
            }

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)

            if showEmailError {
                Text("Valid email is required")
                    .font(.caption)
                    .foregroundStyle(.red)
            }

            Button("Create Account") {
                showNameError = name.isEmpty
                showEmailError = email.isEmpty || !email.contains("@")
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

#Preview { BadFormValidationExample().padding() }
