import SwiftUI

/// Testing Checklist screen with grouped items and progress tracking.
///
/// ## Accessibility
/// - Section headers have `.isHeader` trait.
/// - Toggle buttons announce completion state.
/// - Progress bar announces overall completion.
/// - Reset button has confirmation dialog.
struct TestingChecklistView: View {
    @Bindable var viewModel: TestingChecklistViewModel
    @State private var showResetConfirmation = false

    var body: some View {
        List {
            // Progress section
            Section {
                progressCard
            }

            // Checklist sections
            ForEach(viewModel.groupedItems, id: \.category) { group in
                Section {
                    ForEach(group.items) { item in
                        checklistRow(item: item)
                    }
                } header: {
                    Label(
                        group.category.displayName,
                        systemImage: group.category.iconName
                    )
                    .accessibilityAddTraits(.isHeader)
                }
            }
        }
        .navigationTitle("Testing Checklist")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showResetConfirmation = true
                } label: {
                    Label("Reset", systemImage: "arrow.counterclockwise")
                }
                .accessibilityLabel("Reset checklist")
                .accessibilityHint("Marks all items as incomplete")
            }
        }
        .confirmationDialog(
            "Reset Checklist",
            isPresented: $showResetConfirmation,
            titleVisibility: .visible
        ) {
            Button("Reset All", role: .destructive) {
                viewModel.resetAll()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This will mark all items as incomplete.")
        }
    }

    // MARK: - Progress Card

    private var progressCard: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            HStack {
                Text("Progress")
                    .font(AppTypography.headline)
                Spacer()
                Text(viewModel.completionText)
                    .font(AppTypography.subheadline)
                    .foregroundStyle(AppColors.secondaryText)
            }

            ProgressView(value: viewModel.completionPercentage)
                .tint(AppColors.accent)
                .accessibilityLabel("Checklist progress")
                .accessibilityValue("\(Int(viewModel.completionPercentage * 100)) percent complete")
        }
        .padding(.vertical, AppSpacing.xs)
        .accessibilityElement(children: .combine)
    }

    // MARK: - Checklist Row

    private func checklistRow(item: TestingChecklistItem) -> some View {
        Button {
            viewModel.toggleItem(item)
        } label: {
            HStack(alignment: .top, spacing: AppSpacing.sm) {
                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(
                        item.isCompleted ? AppColors.success : AppColors.secondaryText
                    )
                    .frame(width: 28)

                VStack(alignment: .leading, spacing: AppSpacing.xxs) {
                    Text(item.title)
                        .font(AppTypography.body)
                        .fontWeight(.medium)
                        .foregroundStyle(AppColors.primaryText)
                        .strikethrough(item.isCompleted)

                    Text(item.description)
                        .font(AppTypography.caption)
                        .foregroundStyle(AppColors.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(item.title). \(item.description)")
        .accessibilityValue(item.isCompleted ? "Completed" : "Not completed")
        .accessibilityHint("Double tap to toggle completion")
        .accessibilityAddTraits(item.isCompleted ? .isSelected : [])
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        TestingChecklistView(
            viewModel: TestingChecklistViewModel()
        )
    }
}
