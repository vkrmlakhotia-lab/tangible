import SwiftUI

struct TBookCover: View {
    var photoSet: String = "italy"
    var photoIndex: Int = 0
    var width: CGFloat = 60
    var height: CGFloat = 80
    var badge: String? = nil
    var dim: Bool = false
    var warn: Bool = false

    private func badgeColors(for badge: String) -> (bg: Color, fg: Color) {
        switch badge {
        case "DRAFT":   return (.paperDeep, .ink)
        case "ORDERED": return (.ink, .paper)
        default:        return (.ochre, .paper)
        }
    }

    var body: some View {
        ZStack(alignment: .topTrailing) {
            TPhotoPlaceholder(
                set: photoSet,
                index: photoIndex,
                width: width,
                height: height,
                radius: T.rS,
                dim: dim || warn
            )
            .saturation(warn ? 0.4 : 1)

            if let badge = badge {
                let colors = badgeColors(for: badge)
                Text(badge)
                    .font(TFont.mono(9, weight: .semibold))
                    .tracking(0.6)
                    .foregroundColor(colors.fg)
                    .padding(.vertical, 2)
                    .padding(.horizontal, 6)
                    .background(colors.bg)
                    .clipShape(Capsule())
                    .padding(4)
            }
        }
        .frame(width: width, height: height)
    }
}
