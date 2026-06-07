import SwiftUI

struct DashEmptyView: View {
    @State private var showAccountDrawer = false

    var body: some View {
        ZStack(alignment: .top) {
            Color.paper.ignoresSafeArea()

            VStack(spacing: 0) {
                // Header spacer
                Color.clear.frame(height: 116)

                Spacer()

                // Centered empty content
                VStack(spacing: T.s4) {
                    // Canvas illustration — shelf with tilted book
                    Canvas { context, size in
                        let w = size.width
                        let h = size.height

                        // Bottom shelf line (ink, 1.4pt)
                        var shelfPath = Path()
                        shelfPath.move(to: CGPoint(x: 0, y: h * 0.72))
                        shelfPath.addLine(to: CGPoint(x: w, y: h * 0.72))
                        context.stroke(shelfPath, with: .color(.ink), lineWidth: 1.4)

                        // Shadow line below shelf (hairline, 1pt)
                        var shadowLinePath = Path()
                        shadowLinePath.move(to: CGPoint(x: 0, y: h * 0.74))
                        shadowLinePath.addLine(to: CGPoint(x: w, y: h * 0.74))
                        context.stroke(shadowLinePath, with: .color(.hairline), lineWidth: 1)

                        // Tilted book shape — rotate -9 degrees around book center
                        let bookX: CGFloat = w * 0.20
                        let bookW: CGFloat = 44
                        let bookH: CGFloat = 62
                        let bookY: CGFloat = h * 0.72 - bookH
                        let cx = bookX + bookW / 2
                        let cy = bookY + bookH / 2
                        let angle: CGFloat = -9 * .pi / 180

                        // Build book rect in local coords then rotate
                        func rotatePoint(_ pt: CGPoint, around center: CGPoint, by a: CGFloat) -> CGPoint {
                            let dx = pt.x - center.x
                            let dy = pt.y - center.y
                            return CGPoint(
                                x: center.x + dx * cos(a) - dy * sin(a),
                                y: center.y + dx * sin(a) + dy * cos(a)
                            )
                        }

                        let corners: [CGPoint] = [
                            CGPoint(x: bookX,        y: bookY),
                            CGPoint(x: bookX + bookW, y: bookY),
                            CGPoint(x: bookX + bookW, y: bookY + bookH),
                            CGPoint(x: bookX,        y: bookY + bookH),
                        ].map { rotatePoint($0, around: CGPoint(x: cx, y: cy), by: angle) }

                        var bookPath = Path()
                        bookPath.move(to: corners[0])
                        bookPath.addLine(to: corners[1])
                        bookPath.addLine(to: corners[2])
                        bookPath.addLine(to: corners[3])
                        bookPath.closeSubpath()
                        context.fill(bookPath, with: .color(Color.inkGhost.opacity(0.25)))
                        context.stroke(bookPath, with: .color(.ink), lineWidth: 1.2)

                        // Two horizontal lines inside the book (at 1/3 and 2/3 height)
                        let line1y = bookY + bookH * 0.33
                        let line2y = bookY + bookH * 0.66
                        let lp1l = rotatePoint(CGPoint(x: bookX, y: line1y), around: CGPoint(x: cx, y: cy), by: angle)
                        let lp1r = rotatePoint(CGPoint(x: bookX + bookW, y: line1y), around: CGPoint(x: cx, y: cy), by: angle)
                        let lp2l = rotatePoint(CGPoint(x: bookX, y: line2y), around: CGPoint(x: cx, y: cy), by: angle)
                        let lp2r = rotatePoint(CGPoint(x: bookX + bookW, y: line2y), around: CGPoint(x: cx, y: cy), by: angle)

                        var line1Path = Path()
                        line1Path.move(to: lp1l)
                        line1Path.addLine(to: lp1r)
                        context.stroke(line1Path, with: .color(.inkGhost), lineWidth: 1)

                        var line2Path = Path()
                        line2Path.move(to: lp2l)
                        line2Path.addLine(to: lp2r)
                        context.stroke(line2Path, with: .color(.inkGhost), lineWidth: 1)

                        // Ochre wavy stroke to the right of the book
                        let waveStartX = bookX + bookW + 20
                        let waveY = h * 0.72 - 20
                        var wavePath = Path()
                        wavePath.move(to: CGPoint(x: waveStartX, y: waveY))
                        wavePath.addCurve(
                            to: CGPoint(x: waveStartX + 60, y: waveY),
                            control1: CGPoint(x: waveStartX + 15, y: waveY - 14),
                            control2: CGPoint(x: waveStartX + 45, y: waveY + 14)
                        )
                        context.stroke(
                            wavePath,
                            with: .color(Color.ochre.opacity(0.75)),
                            style: StrokeStyle(lineWidth: 2, lineCap: .round)
                        )
                    }
                    .frame(width: 200, height: 120)

                    Text("Your shelf is empty.")
                        .font(TFont.serif(24, italic: true))
                        .foregroundColor(.ink)
                        .multilineTextAlignment(.center)

                    Text("Drafts and books you've ordered will live here. Start with what's already in your photos.")
                        .font(TFont.body)
                        .foregroundColor(.inkSoft)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: 260)

                    // Dashed "Make a new book" card
                    newBookCard
                        .padding(.top, T.s2)
                }
                .padding(.horizontal, T.s5)

                Spacer()
            }

            // Fixed header
            headerView
        }
        .sheet(isPresented: $showAccountDrawer) {
            DashAccountDrawer()
        }
    }

    // MARK: - New Book Dashed Card

    private var newBookCard: some View {
        HStack(spacing: T.s3) {
            Image(systemName: "plus")
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(.ink)
            Text("Make a new book")
                .font(TFont.sans(17, weight: .medium))
                .foregroundColor(.ink)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 60)
        .overlay(
            RoundedRectangle(cornerRadius: T.rL)
                .stroke(Color.ink, style: StrokeStyle(lineWidth: 1.5, dash: [6, 4]))
        )
        .contentShape(RoundedRectangle(cornerRadius: T.rL))
        .onTapGesture {}
    }

    // MARK: - Header

    private var headerView: some View {
        VStack(spacing: 0) {
            HStack(spacing: T.s3) {
                Button(action: { showAccountDrawer = true }) {
                    ZStack {
                        Circle()
                            .fill(Color.paperWarm)
                            .frame(width: 36, height: 36)
                            .overlay(Circle().stroke(Color.hairline, lineWidth: 1))
                        Text("S")
                            .font(TFont.serif(16))
                            .foregroundColor(.ink)
                    }
                }

                VStack(alignment: .leading, spacing: 1) {
                    Text("Hi, Sarah")
                        .font(TFont.sans(17, weight: .medium))
                        .foregroundColor(.ink)
                    Text("Your books")
                        .font(TFont.caption)
                        .foregroundColor(.inkSoft)
                }

                Spacer()

                Button(action: { showAccountDrawer = true }) {
                    Image(systemName: "line.3.horizontal")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.ink)
                }
            }
            .padding(.horizontal, T.s5)
            .padding(.top, 56)
            .padding(.bottom, T.s4)
            .background(Color.paper)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    DashEmptyView()
}
