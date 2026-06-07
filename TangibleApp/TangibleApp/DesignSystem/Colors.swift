import SwiftUI

extension Color {
    // Paper scale
    static let paper      = Color(hex: "F4F0E8")
    static let paperWarm  = Color(hex: "EDE7DA")
    static let paperDeep  = Color(hex: "E0D7C4")

    // Ink scale
    static let ink        = Color(hex: "1C1A17")
    static let inkSoft    = Color(hex: "5A554B")
    static let inkGhost   = Color(hex: "A89F8E")
    static let hairline   = Color(hex: "D4CCB8")

    // Accent
    static let ochre      = Color(hex: "B8842A")
    static let ochreSoft  = Color(hex: "E5C277")

    init(hex: String) {
        let h = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: h).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}
