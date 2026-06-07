import SwiftUI

struct TSpread: View {
    var layout: SpreadLayout = .twin
    var width: CGFloat = 280
    var photoSet: String = "italy"
    var photoStartIndex: Int = 0
    var isBlank: Bool = false
    var dim: Bool = false
    var selectedCellIndex: Int = -1

    var height: CGFloat { width * 0.36 }

    // Cell definitions as [x%, y%, w%, h%]
    private var cells: [[CGFloat]] {
        switch layout {
        case .full:
            return [[0, 0, 100, 100]]
        case .twin:
            return [[0, 0, 49, 100], [51, 0, 49, 100]]
        case .triptych:
            return [[0, 0, 32, 100], [34, 0, 32, 100], [68, 0, 32, 100]]
        case .quad:
            return [[0, 0, 49, 49], [51, 0, 49, 49], [0, 51, 49, 49], [51, 51, 49, 49]]
        case .hero:
            return [[0, 0, 65, 100], [67, 0, 33, 49], [67, 51, 33, 49]]
        case .grid6:
            return [[0, 0, 32, 49], [34, 0, 32, 49], [68, 0, 32, 49],
                    [0, 51, 32, 49], [34, 51, 32, 49], [68, 51, 32, 49]]
        }
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            // Paper background
            RoundedRectangle(cornerRadius: 2)
                .fill(Color.paper)
                .overlay(
                    RoundedRectangle(cornerRadius: 2)
                        .stroke(Color.hairline, lineWidth: 1)
                )
                .shadow(
                    color: Color.ink.opacity(T.elev1Shadow.color),
                    radius: T.elev1Shadow.blur,
                    x: 0,
                    y: T.elev1Shadow.y
                )

            if isBlank {
                // Dashed blank state
                RoundedRectangle(cornerRadius: 2)
                    .stroke(Color.inkGhost, style: StrokeStyle(lineWidth: 1, dash: [4, 3]))
                    .padding(4)

                VStack(spacing: T.s1) {
                    Text("+")
                        .font(TFont.monoS)
                        .foregroundColor(.inkGhost)
                    Text("tap to add photos")
                        .font(TFont.monoS)
                        .foregroundColor(.inkGhost)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                // Photo cells
                ForEach(Array(cells.enumerated()), id: \.offset) { cellIndex, cell in
                    let cellX     = cell[0] / 100 * width
                    let cellY     = cell[1] / 100 * height
                    let cellW     = cell[2] / 100 * width
                    let cellH     = cell[3] / 100 * height
                    let isSelected = cellIndex == selectedCellIndex

                    TPhotoFill(set: photoSet, index: photoStartIndex + cellIndex, dim: dim)
                        .frame(width: cellW, height: cellH)
                        .clipShape(RoundedRectangle(cornerRadius: 1))
                        .overlay(
                            RoundedRectangle(cornerRadius: 1)
                                .stroke(isSelected ? Color.ink : Color.clear, lineWidth: 2)
                        )
                        .position(x: cellX + cellW / 2, y: cellY + cellH / 2)
                }

                // Center divider
                Rectangle()
                    .fill(Color.hairline)
                    .frame(width: 1, height: height * 0.9)
                    .position(x: width * 0.5, y: height * 0.5 + height * 0.05)
            }
        }
        .frame(width: width, height: height)
        .clipped()
    }
}
