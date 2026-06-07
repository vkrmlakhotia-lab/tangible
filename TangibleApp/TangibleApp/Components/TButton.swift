import SwiftUI

enum TButtonVariant { case primary, secondary, ghost }

struct TButton: View {
    var label: String
    var variant: TButtonVariant = .primary
    var full: Bool = false
    var disabled: Bool = false
    var leading: AnyView? = nil
    var trailing: AnyView? = nil
    var action: () -> Void = {}

    var bgColor: Color {
        if disabled { return .paperDeep }
        switch variant {
        case .primary:   return .ink
        case .secondary: return .clear
        case .ghost:     return .clear
        }
    }
    var fgColor: Color {
        if disabled { return .inkGhost }
        switch variant {
        case .primary:   return .paper
        case .secondary: return .ink
        case .ghost:     return .ink
        }
    }
    var borderColor: Color {
        switch variant {
        case .primary: return .clear
        case .secondary: return .ink
        case .ghost: return .clear
        }
    }

    var body: some View {
        Button(action: disabled ? {} : action) {
            HStack(spacing: T.s2) {
                if let l = leading { l }
                Text(label)
                    .font(TFont.sans(17, weight: .medium))
                    .foregroundColor(fgColor)
                if let t = trailing { t }
            }
            .frame(maxWidth: full ? .infinity : nil)
            .frame(height: 52)
            .padding(.horizontal, full ? 0 : T.s5)
            .background(bgColor)
            .overlay(
                RoundedRectangle(cornerRadius: T.rPill)
                    .stroke(borderColor, lineWidth: 1.5)
            )
            .clipShape(RoundedRectangle(cornerRadius: T.rPill))
        }
        .disabled(disabled)
    }
}
