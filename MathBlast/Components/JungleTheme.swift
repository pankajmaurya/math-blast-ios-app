import SwiftUI

enum Jungle {
    static let bg          = Color(hex: "0a1a08")
    static let surface     = Color(hex: "112010")
    static let border      = Color(hex: "1e4020")
    static let borderLight = Color(hex: "2a5a2a")
    static let accent      = Color(hex: "4caf50")
    static let accentBright = Color(hex: "7ee86a")
    static let accentDim   = Color(hex: "2d6b30")
    static let text        = Color(hex: "c8f0b0")
    static let textMuted   = Color(hex: "4a7a4a")
    static let textDim     = Color(hex: "2a5a2a")
    static let correct     = Color(hex: "22c55e")
    static let wrong       = Color(hex: "ef4444")
    static let gold        = Color(hex: "fbbf24")

    static let correctBg   = Color(hex: "0d2a10")
    static let wrongBg     = Color(hex: "2a1010")
}

extension Color {
    init(hex: String) {
        let h = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: h).scanHexInt64(&int)
        let r, g, b: UInt64
        switch h.count {
        case 6:
            (r, g, b) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (0, 0, 0)
        }
        self.init(red: Double(r)/255, green: Double(g)/255, blue: Double(b)/255)
    }
}
