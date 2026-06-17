import SwiftUI

/// Displays a code snippet in plain monospaced text with a Copy button.
///
/// ## Accessibility
/// - The code block has a descriptive label.
/// - The Copy button has a clear label and hint.
/// - Content scrolls horizontally for long lines.
struct CodeSnippetView: View {
    let code: String
    @State private var copied = false

    var body: some View {
        VStack(alignment: .trailing, spacing: 0) {
            // Copy button
            Button {
                UIPasteboard.general.string = code
                withAnimation(.easeInOut(duration: 0.2)) {
                    copied = true
                }
                // Reset after 2 seconds
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    withAnimation { copied = false }
                }
            } label: {
                Label(
                    copied ? "Copied!" : "Copy",
                    systemImage: copied ? "checkmark" : "doc.on.doc"
                )
                .font(AppTypography.caption)
                .foregroundStyle(copied ? AppColors.success : AppColors.accent)
            }
            .padding(.trailing, AppSpacing.sm)
            .padding(.top, AppSpacing.xs)
            .accessibilityLabel(copied ? "Code copied" : "Copy code")
            .accessibilityHint("Copies the code snippet to the clipboard")

            // Code content
            ScrollView(.horizontal, showsIndicators: false) {
                Text(code)
                    .font(AppTypography.code)
                    .foregroundStyle(AppColors.primaryText)
                    .padding(AppSpacing.sm)
                    .textSelection(.enabled)
            }
        }
        .background(
            RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall)
                .fill(AppColors.codeBackground)
        )
        .overlay(
            RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall)
                .strokeBorder(AppColors.codeBorder, lineWidth: 0.5)
        )
        .accessibilityElement(children: .contain)
    }
}

// MARK: - Preview

#Preview {
    CodeSnippetView(
        code: """
        Button(action: { openCart() }) {
            Image(systemName: "cart")
        }
        .accessibilityLabel("Shopping Cart")
        .accessibilityHint("Opens your shopping cart")
        """
    )
    .padding()
}
