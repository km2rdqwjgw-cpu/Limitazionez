import SwiftUI

struct FeedbackSheet: View {
    let onSelect: (Int) -> Void

    private let steps: [(emoji: String, label: String)] = [
        ("😐", "Inte alls"),
        ("🙂", "Lite"),
        ("😊", "En del"),
        ("🤩", "Mycket"),
        ("🔥", "Massor")
    ]

    var body: some View {
        VStack(spacing: 28) {
            Text("Hur mycket inspiration väckte övningen?")
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(Theme.textPrimary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)
                .padding(.top, 36)
            HStack(spacing: 0) {
                ForEach(Array(steps.enumerated()), id: \.offset) { index, step in
                    Button {
                        onSelect(index + 1)
                    } label: {
                        VStack(spacing: 8) {
                            Text(step.emoji)
                                .font(.system(size: 34))
                            Text(step.label)
                                .font(.system(size: 11))
                                .foregroundStyle(Theme.textSecondary)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: 44)
                    }
                }
            }
            .padding(.horizontal, 16)
            Spacer()
        }
        .padding(.bottom, 32)
        .presentationDetents([.medium])
    }
}
