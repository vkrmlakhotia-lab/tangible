import SwiftUI

struct TEyebrow: View {
    var text: String
    var color: Color = .ochre

    var body: some View {
        Text("◆ \(text.uppercased())")
            .font(TFont.monoS)
            .tracking(1.0)
            .foregroundColor(color)
    }
}
