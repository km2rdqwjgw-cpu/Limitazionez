import Foundation

final class ChallengeStore: ObservableObject {
    @Published var current: Challenge
    @Published var showFeedback = false
    @Published private(set) var ratings: [String: [Int]] = [:]

    private var history: [Challenge] = []
    private let library: [Challenge]
    private var usedIds: Set<String> = []

    init(library: [Challenge]) {
        self.library = library
        let first = library.first ?? Challenge(id: "empty", kicker: "", title: "Inga utmaningar", instruction: "Lägg till challenges.json i projektet.", ideas: [])
        self.current = first
        usedIds.insert(first.id)
    }

    static func loadLibrary() -> [Challenge] {
        guard let url = Bundle.main.url(forResource: "challenges", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let file = try? JSONDecoder().decode(ChallengeLibraryFile.self, from: data) else {
            return [Challenge(id: "sample", kicker: "Creative", title: "Tre toner.", instruction: "Välj tre valfria toner och skapa en musikalisk fras med dem.", ideas: [])]
        }
        return file.challenges
    }

    func createNext() {
        showFeedback = true
    }

    func rate(_ value: Int) {
        ratings[current.id, default: []].append(value)
        showFeedback = false
        history.append(current)
        current = nextChallenge()
    }

    func goBack() {
        guard let previous = history.popLast() else { return }
        usedIds.remove(current.id)
        current = previous
    }

    private func nextChallenge() -> Challenge {
        let remaining = library.filter { !usedIds.contains($0.id) }
        let pool = remaining.isEmpty ? library : remaining
        guard let next = pool.randomElement() else { return current }
        usedIds.insert(next.id)
        return next
    }
}
