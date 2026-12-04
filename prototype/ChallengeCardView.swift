import SwiftUI

struct ChallengeCardView: View {
    let challenge: Challenge
    @State private var ideasExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(challenge.kicker.uppercased())
                .font(.system(size: 11, weight: .semibold))
                .kerning(0.9)
                .foregroundStyle(Theme.accent)
            Text(challenge.title)
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
                .padding(.top, 14)
            Text(challenge.instruction)
                .font(.system(size: 17))
                .lineSpacing(4)
                .foregroundStyle(Theme.textPrimary)
                .padding(.top, 16)
            if !challenge.ideas.isEmpty {
                Button {
                    withAnimation(.easeOut(duration: 0.25)) {
                        ideasExpanded.toggle()
                    }
                } label: {
                    Label("Behöver du en idé?", systemImage: ideasExpanded ? "chevron.up" : "chevron.down")
                        .font(.system(size: 15))
                        .foregroundStyle(Theme.textSecondary)
                }
                .padding(.top, 22)
                if ideasExpanded {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(challenge.ideas, id: \.self) { idea in
                            Text("→ " + idea)
                        }
                    }
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
                    .padding(.leading, 14)
                    .padding(.top, 12)
                    .background(alignment: .leading) {
                        GeometryReader { geo in
                            Rectangle()
                                .fill(Theme.accent)
                                .frame(width: 2, height: geo.size.height)
                        }
                    }
                }
            }
        }
        .padding(.horizontal, 28)
        .padding(.vertical, 32)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.bgCard)
        .overlay(RoundedRectangle(cornerRadius: 24).stroke(Theme.line))
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}
