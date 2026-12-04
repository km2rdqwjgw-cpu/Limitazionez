import SwiftUI

@main
struct LimitationsApp: App {
    @StateObject private var store: ChallengeStore

    init() {
        _store = StateObject(wrappedValue: ChallengeStore(library: ChallengeStore.loadLibrary()))
    }

    var body: some Scene {
        WindowGroup {
            ContentView(store: store)
        }
    }
}
