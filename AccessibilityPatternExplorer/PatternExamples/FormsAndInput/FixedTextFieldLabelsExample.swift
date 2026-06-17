import SwiftUI

/// ✅ FIXED: Text fields with persistent visible labels and accessibility labels.
///
/// Labels remain visible while typing. `.accessibilityLabel()` ensures
/// VoiceOver always reads the field name.
struct FixedTextFieldLabelsExample: View {
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Sign In")
                .font(.headline)

            // ✅ Persistent visible label + prompt for format hint
            VStack(alignment: .leading, spacing: 4) {
                Text("Email")
                    .font(.subheadline)
                    .fontWeight(.medium)
                TextField("Email", text: $email, prompt: Text("john@example.com"))
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .accessibilityLabel("Email")
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("Password")
                    .font(.subheadline)
                    .fontWeight(.medium)
                SecureField("Password", text: $password, prompt: Text("Enter password"))
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.password)
                    .accessibilityLabel("Password")
            }

            Button("Sign In") {}
                .buttonStyle(.borderedProminent)
        }
    }
}

#Preview { FixedTextFieldLabelsExample().padding() }
