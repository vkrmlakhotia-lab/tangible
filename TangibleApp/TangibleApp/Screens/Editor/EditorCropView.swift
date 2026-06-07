import SwiftUI

struct EditorCropView: View {
    var onDone: () -> Void = {}
    var onCancel: () -> Void = {}

    // Crop frame constants
    private let photoWidth: CGFloat = 300
    private let photoHeight: CGFloat = 400
    private let cropLeft: CGFloat = 30
    private let cropTop: CGFloat = 80
    private let cropSize: CGFloat = 240

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 0) {
                // Top bar
                topBar

                Spacer()

                // Crop canvas
                cropCanvas

                Spacer()

                // Bottom controls
                bottomControls
                    .padding(.bottom, 40)
            }
        }
    }

    // MARK: - Top Bar

    private var topBar: some View {
        HStack {
            Button(action: onCancel) {
                Text("Cancel")
                    .font(TFont.body)
                    .foregroundColor(.paper)
            }

            Spacer()

            Text("Crop")
                .font(TFont.serif(18))
                .foregroundColor(.paper)

            Spacer()

            Button(action: onDone) {
                Text("Done")
                    .font(TFont.sans(15, weight: .medium))
                    .foregroundColor(.ochre)
            }
        }
        .padding(.horizontal, T.s5)
        .frame(height: 56)
        .padding(.top, 47)
    }

    // MARK: - Crop Canvas

    private var cropCanvas: some View {
        ZStack {
            // Photo placeholder at slight brightness
            TPhotoPlaceholder(
                set: "italy",
                index: 0,
                width: photoWidth,
                height: photoHeight,
                radius: 0
            )
            .brightness(0.15)

            // Dark mat with crop hole
            cropMat

            // Rule of thirds grid
            rulesOfThird

            // Corner handles
            cornerHandles
        }
        .frame(width: photoWidth, height: photoHeight)
        .clipped()
    }

    // MARK: - Dark Mat (path with hole for even-odd fill)

    private var cropMat: some View {
        GeometryReader { geo in
            let bounds = CGRect(origin: .zero, size: geo.size)
            let cropRect = CGRect(x: cropLeft, y: cropTop, width: cropSize, height: cropSize)

            Path { p in
                p.addRect(bounds)
                p.addRect(cropRect)
            }
            .fill(
                Color.black.opacity(0.62),
                style: FillStyle(eoFill: true)
            )

            // Crop frame border (paper, 2pt)
            Path { p in
                p.addRect(cropRect)
            }
            .stroke(Color.paper, lineWidth: 2)
        }
    }

    // MARK: - Rule of Thirds

    private var rulesOfThird: some View {
        ZStack {
            // Vertical lines at 1/3 and 2/3 of crop width
            let v1x = cropLeft + cropSize / 3
            let v2x = cropLeft + cropSize * 2 / 3
            let hBottom = cropTop + cropSize

            Path { p in
                p.move(to: CGPoint(x: v1x, y: cropTop))
                p.addLine(to: CGPoint(x: v1x, y: hBottom))
            }
            .stroke(Color.paper.opacity(0.32), lineWidth: 0.5)

            Path { p in
                p.move(to: CGPoint(x: v2x, y: cropTop))
                p.addLine(to: CGPoint(x: v2x, y: hBottom))
            }
            .stroke(Color.paper.opacity(0.32), lineWidth: 0.5)

            // Horizontal lines at 1/3 and 2/3 of crop height
            let h1y = cropTop + cropSize / 3
            let h2y = cropTop + cropSize * 2 / 3
            let vRight = cropLeft + cropSize

            Path { p in
                p.move(to: CGPoint(x: cropLeft, y: h1y))
                p.addLine(to: CGPoint(x: vRight, y: h1y))
            }
            .stroke(Color.paper.opacity(0.32), lineWidth: 0.5)

            Path { p in
                p.move(to: CGPoint(x: cropLeft, y: h2y))
                p.addLine(to: CGPoint(x: vRight, y: h2y))
            }
            .stroke(Color.paper.opacity(0.32), lineWidth: 0.5)
        }
        .frame(width: photoWidth, height: photoHeight)
    }

    // MARK: - Corner Handles

    private var cornerHandles: some View {
        let handleSize: CGFloat = 16
        let lineW: CGFloat = 3
        let fgColor = Color.paper

        // Top-left
        let tl = CGPoint(x: cropLeft, y: cropTop)
        // Top-right
        let tr = CGPoint(x: cropLeft + cropSize, y: cropTop)
        // Bottom-left
        let bl = CGPoint(x: cropLeft, y: cropTop + cropSize)
        // Bottom-right
        let br = CGPoint(x: cropLeft + cropSize, y: cropTop + cropSize)

        return ZStack {
            // Top-left
            Path { p in
                p.move(to: CGPoint(x: tl.x, y: tl.y + handleSize))
                p.addLine(to: CGPoint(x: tl.x, y: tl.y))
                p.addLine(to: CGPoint(x: tl.x + handleSize, y: tl.y))
            }
            .stroke(fgColor, style: StrokeStyle(lineWidth: lineW, lineCap: .round, lineJoin: .round))

            // Top-right
            Path { p in
                p.move(to: CGPoint(x: tr.x - handleSize, y: tr.y))
                p.addLine(to: CGPoint(x: tr.x, y: tr.y))
                p.addLine(to: CGPoint(x: tr.x, y: tr.y + handleSize))
            }
            .stroke(fgColor, style: StrokeStyle(lineWidth: lineW, lineCap: .round, lineJoin: .round))

            // Bottom-left
            Path { p in
                p.move(to: CGPoint(x: bl.x, y: bl.y - handleSize))
                p.addLine(to: CGPoint(x: bl.x, y: bl.y))
                p.addLine(to: CGPoint(x: bl.x + handleSize, y: bl.y))
            }
            .stroke(fgColor, style: StrokeStyle(lineWidth: lineW, lineCap: .round, lineJoin: .round))

            // Bottom-right
            Path { p in
                p.move(to: CGPoint(x: br.x - handleSize, y: br.y))
                p.addLine(to: CGPoint(x: br.x, y: br.y))
                p.addLine(to: CGPoint(x: br.x, y: br.y - handleSize))
            }
            .stroke(fgColor, style: StrokeStyle(lineWidth: lineW, lineCap: .round, lineJoin: .round))
        }
        .frame(width: photoWidth, height: photoHeight)
    }

    // MARK: - Bottom Controls

    private var bottomControls: some View {
        HStack(spacing: 0) {
            cropControlItem(label: "ASPECT", value: "Free")
            cropControlItem(label: "ROTATE", value: "0°")
            resetControlItem
        }
        .padding(.horizontal, T.s5)
    }

    private func cropControlItem(label: String, value: String) -> some View {
        VStack(spacing: 4) {
            Text(label)
                .font(TFont.monoS)
                .foregroundColor(Color.paper.opacity(0.6))
            Text(value)
                .font(TFont.sans(15, weight: .medium))
                .foregroundColor(.paper)
        }
        .frame(maxWidth: .infinity)
    }

    private var resetControlItem: some View {
        VStack(spacing: 4) {
            Text("RESET")
                .font(TFont.monoS)
                .foregroundColor(Color.paper.opacity(0.6))
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    EditorCropView()
}
