import SwiftUI

/// ❌ BAD: Text fields use only placeholder text as labels.
///
/// When the user starts typing, the placeholder vanishes and VoiceOver
/// can only read "text field" — the user forgets which field they're in.
struct BadTextFieldLabelsExample: View {
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack(spacing: 16) {
            Text("Sign In")
                .font(.headline)

            // ❌ Placeholder-only labels
            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .textContentType(.emailAddress)
                .keyboardType(.emailAddress)

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)
                .textContentType(.password)

            Button("Sign In") {}
                .buttonStyle(.borderedProminent)
        }
    }
}

#Preview { BadTextFieldLabelsExample().padding() }
