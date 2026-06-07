import SwiftUI

struct TScribble: View {
    var width: CGFloat = 64
    var color: Color = .ochre

    var height: CGFloat { width * 0.18 }

    var body: some View {
        let h = height
        let w = width

        Path { p in
            p.move(to: CGPoint(x: 2, y: h / 2))
            p.addQuadCurve(
                to: CGPoint(x: w * 0.2, y: h / 2),
                control: CGPoint(x: w * 0.1, y: 0)
            )
            p.addQuadCurve(
                to: CGPoint(x: w * 0.4, y: h / 2),
                control: CGPoint(x: w * 0.3, y: h)
            )
            p.addQuadCurve(
                to: CGPoint(x: w * 0.6, y: h / 2),
                control: CGPoint(x: w * 0.5, y: 0)
            )
            p.addQuadCurve(
                to: CGPoint(x: w * 0.8, y: h / 2),
                control: CGPoint(x: w * 0.7, y: h)
            )
            p.addQuadCurve(
                to: CGPoint(x: w - 2, y: h / 2),
                control: CGPoint(x: w * 0.9, y: 0)
            )
        }
        .stroke(color, style: StrokeStyle(lineWidth: 1.6, lineCap: .round, lineJoin: .round))
        .frame(width: width, height: height)
    }
}
