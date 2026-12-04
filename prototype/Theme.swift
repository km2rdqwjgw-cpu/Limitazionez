import SwiftUI

enum Theme {
    static let bg = Color(hex: "0B0B10")
    static let bgCard = Color(hex: "16161E")
    static let line = Color.white.opacity(0.08)
    static let accent = Color(hex: "4C8DFF")
    static let textPrimary = Color(hex: "F5F5F7")
    static let textSecondary = Color(hex: "F5F5F7").opacity(0.60)
    static let dot = Color.white.opacity(0.05)
}

extension Color {
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var value: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&value)
        let a, r, g, b: UInt64
        switch cleaned.count {
        case 6:
            (a, r, g, b) = (255, value >> 16, value >> 8 & 0xFF, value & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(.sRGB, red: Double(r) / 255, green: Double(g) / 255, blue: Double(b) / 255, opacity: Double(a) / 255)
    }
}
