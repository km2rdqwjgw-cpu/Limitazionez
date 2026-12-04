import SwiftUI

struct ContentView: View {
    @StateObject private var store: ChallengeStore

    init(store: ChallengeStore) {
        _store = StateObject(wrappedValue: store)
    }

    var body: some View {
        ZStack {
            Theme.bg.ignoresSafeArea()
            DotPattern().ignoresSafeArea()
            VStack(spacing: 0) {
                Text("Limitations")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(Theme.textPrimary)
                    .padding(.top, 12)
                Spacer()
                ChallengeCardView(challenge: store.current)
                    .id(store.current.id)
                    .padding(.horizontal, 24)
                    .transition(.asymmetric(
                        insertion: .scale(scale: 0.96).combined(with: .opacity),
                        removal: .opacity
                    ))
                    .animation(.easeOut(duration: 0.3), value: store.current.id)
                    .gesture(backGesture)
                Spacer()
                Button {
                    store.createNext()
                } label: {
                    Text("Create")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Theme.accent)
                        .clipShape(Capsule())
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 16)
            }
        }
        .sheet(isPresented: $store.showFeedback) {
            FeedbackSheet { value in
                store.rate(value)
            }
        }
    }

    private var backGesture: some Gesture {
        DragGesture(minimumDistance: 30)
            .onEnded { value in
                if value.translation.width > 100 {
                    withAnimation(.easeOut(duration: 0.3)) {
                        store.goBack()
                    }
                }
            }
    }
}
