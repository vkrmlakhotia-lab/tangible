import SwiftUI

struct TWordmark: View {
    var size: CGFloat = 28
    var dark: Bool = false

    var body: some View {
        Text("Tangible")
            .font(TFont.serif(size))
            .tracking(size * -0.02)
            .foregroundColor(dark ? .paper : .ink)
    }
}
