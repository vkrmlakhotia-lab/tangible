import SwiftUI

struct TPhotoPlaceholder: View {
    var set: String = "italy"
    var index: Int = 0
    var width: CGFloat
    var height: CGFloat
    var radius: CGFloat = T.rS
    var dim: Bool = false
    var grayscale: Bool = false

    var body: some View {
        let seed = MockData.photoColor(set: set, index: index)
        RoundedRectangle(cornerRadius: radius)
            .fill(Color(red: seed.r, green: seed.g, blue: seed.b))
            .frame(width: width, height: height)
            .opacity(dim ? 0.5 : 1)
            .saturation(grayscale ? 0.3 : 1)
    }
}

struct TPhotoFill: View {
    var set: String = "italy"
    var index: Int = 0
    var dim: Bool = false

    var body: some View {
        let seed = MockData.photoColor(set: set, index: index)
        Color(red: seed.r, green: seed.g, blue: seed.b)
            .opacity(dim ? 0.5 : 1)
    }
}
