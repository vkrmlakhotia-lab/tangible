import SwiftUI

// TODO: Replace Georgia with "GT Sectra" and system font with "Söhne" once font files are embedded.
// To swap: add .ttf files to the project, list them in Info.plist under UIAppFonts,
// then change the strings below from "Georgia" / ".AppleSystemUIFont" to the real names.

enum TFont {
    // Serif — Georgia approximates GT Sectra (editorial, high-contrast)
    static func serif(_ size: CGFloat, weight: Font.Weight = .regular, italic: Bool = false) -> Font {
        // TODO: replace "Georgia" with "GTSectra-Book" once font is added
        italic
            ? Font.custom("Georgia-Italic", size: size)
            : Font.custom("Georgia", size: size)
    }

    // Sans — SF Pro (system) matches Söhne closely
    static func sans(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .default)
    }

    // Mono — SF Mono
    static func mono(_ size: CGFloat, weight: Font.Weight = .medium) -> Font {
        .system(size: size, weight: weight, design: .monospaced)
    }

    // Named scales from the design spec
    static let displayXL = serif(40)
    static let displayL  = serif(32)
    static let displayM  = serif(24, weight: .semibold)
    static let title     = serif(20, weight: .semibold)
    static let bodyL     = sans(17)
    static let body      = sans(15)
    static let caption   = sans(13)
    static let monoS     = mono(11, weight: .semibold)
}

// Convenience modifiers
struct MonoSStyle: ViewModifier {
    var color: Color = .inkSoft
    func body(content: Content) -> some View {
        content
            .font(TFont.monoS)
            .foregroundColor(color)
            .textCase(.uppercase)
            .tracking(1.0)
    }
}

extension View {
    func monoSStyle(color: Color = .inkSoft) -> some View {
        modifier(MonoSStyle(color: color))
    }
}
