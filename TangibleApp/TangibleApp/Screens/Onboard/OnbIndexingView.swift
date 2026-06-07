import SwiftUI

struct OnbIndexingView: View {
    var onNext: () -> Void = {}
    @State private var progressWidth: CGFloat = 0

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.paper.ignoresSafeArea()

            VStack(spacing: 0) {
                // Progress dots
                OnbIndexProgressDots(step: 3)
                    .padding(.top, 60)
                    .padding(.bottom, T.s4)

                VStack(spacing: 0) {
                    // Eyebrow
                    TEyebrow(text: "DRAFTING YOUR STORY")
                        .padding(.bottom, T.s3)

                    // Headline
                    (
                        Text("Reading ")
                            .font(TFont.serif(32))
                            .foregroundColor(.ink)
                        + Text("12,847")
                            .font(TFont.serif(32, italic: true))
                            .foregroundColor(.ochre)
                        + Text("\nof your moments")
                            .font(TFont.serif(32))
                            .foregroundColor(.ink)
                    )
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.bottom, T.s5)

                    // Photo stack
                    ZStack {
                        TPhotoPlaceholder(set: "italy", index: 3, width: 172, height: 130, radius: T.rS)
                            .rotationEffect(.degrees(7))
                            .offset(x: 0, y: 28)

                        TPhotoPlaceholder(set: "italy", index: 2, width: 172, height: 130, radius: T.rS)
                            .rotationEffect(.degrees(-2))
                            .offset(x: 0, y: 18)

                        TPhotoPlaceholder(set: "italy", index: 1, width: 172, height: 130, radius: T.rS)
                            .rotationEffect(.degrees(4))
                            .offset(x: 0, y: 8)

                        TPhotoPlaceholder(set: "italy", index: 0, width: 172, height: 130, radius: T.rS)
                            .rotationEffect(.degrees(-6))
                            .offset(x: 0, y: 0)
                    }
                    .frame(height: 180)
                    .padding(.bottom, T.s5)

                    // Status card
                    VStack(alignment: .leading, spacing: T.s2) {
                        Text("NOW")
                            .font(TFont.monoS)
                            .foregroundColor(.inkSoft)

                        (
                            Text("Finding your ")
                                .font(TFont.sans(17, weight: .medium))
                                .foregroundColor(.ink)
                            + Text("best smiles")
                                .font(TFont.serif(17, italic: true))
                                .foregroundColor(.ochre)
                            + Text("\u{2026}")
                                .font(TFont.sans(17, weight: .medium))
                                .foregroundColor(.ink)
                        )

                        Text("\u{21BB} choosing favorites \u{00B7} discarding screenshots \u{00B7} grouping trips")
                            .font(TFont.caption)
                            .foregroundColor(.inkSoft)
                    }
                    .padding(.horizontal, T.s4)
                    .padding(.vertical, T.s4)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.paperWarm)
                    .overlay(
                        RoundedRectangle(cornerRadius: T.rM)
                            .stroke(Color.hairline, lineWidth: 1)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: T.rM))
                    .padding(.horizontal, T.s5)
                    .padding(.bottom, T.s5)
                }
                .padding(.top, T.s2)

                Spacer()

                // Progress bar
                VStack(spacing: T.s2) {
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 1)
                                .fill(Color.hairline)
                                .frame(height: 2)
                            RoundedRectangle(cornerRadius: 1)
                                .fill(Color.ochre)
                                .frame(width: geo.size.width * 0.68, height: 2)
                        }
                    }
                    .frame(height: 2)
                    .padding(.horizontal, T.s5)

                    Text("68% \u{00B7} READING YOUR LIBRARY")
                        .font(TFont.monoS)
                        .foregroundColor(.inkSoft)
                }
                .padding(.bottom, T.s4)

                // Home indicator
                Capsule()
                    .fill(Color.ink.opacity(0.18))
                    .frame(width: 134, height: 5)
                    .padding(.bottom, 8)
            }
        }
    }
}

private struct OnbIndexProgressDots: View {
    var step: Int
    var totalSteps: Int = 4

    var body: some View {
        HStack(spacing: T.s2) {
            ForEach(1...totalSteps, id: \.self) { i in
                let isActive = i == step
                if isActive {
                    Capsule()
                        .fill(Color.ink)
                        .frame(width: 18, height: 6)
                } else {
                    Circle()
                        .stroke(Color.ink, lineWidth: 1.5)
                        .frame(width: 6, height: 6)
                }
            }
        }
    }
}

#Preview {
    OnbIndexingView()
}
