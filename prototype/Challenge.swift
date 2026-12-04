import Foundation

struct Challenge: Codable, Identifiable, Equatable {
    let id: String
    let kicker: String
    let title: String
    let instruction: String
    let ideas: [String]
}

struct ChallengeLibraryFile: Codable {
    let version: String
    let language: String
    let challenges: [Challenge]
}
