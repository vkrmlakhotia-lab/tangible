import SwiftUI

struct CheckoutSuccessView: View {
    var onTrack: () -> Void = {}
    var onNewBook: () -> Void = {}

    var body: some View {
        ZStack {
            Color.paperWarm.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    Color.clear.frame(height: 47)

                    VStack(alignment: .center, spacing: T.s5) {
                        // Checkmark circle
                        checkmarkCircle
                            .padding(.top, 60)

                        // Headline
                        Text("On its way.")
                            .font(TFont.serif(36, italic: true))
                            .foregroundColor(.ink)
                            .multilineTextAlignment(.center)

                        // Scribble underline
                        TScribble(width: 120, color: .ochre)

                        // Order reference + receipt
                        VStack(spacing: T.s2) {
                            Text("Order #TG-48-2031")
                                .font(TFont.mono(14, weight: .medium))
                                .foregroundColor(.ink)

                            Text("Receipt sent to sarah@me.com")
                                .font(TFont.sans(15))
                                .foregroundColor(.inkSoft)
                                .multilineTextAlignment(.center)
                        }

                        // Shipping card
                        shippingCard
                            .padding(.horizontal, 28)

                        // Buttons
                        VStack(spacing: T.s3) {
                            TButton(
                                label: "Track this order",
                                variant: .primary,
                                full: true,
                                action: onTrack
                            )

                            TButton(
                                label: "Make another book",
                                variant: .secondary,
                                full: true,
                                action: onNewBook
                            )
                        }
                        .padding(.horizontal, 28)
                        .padding(.top, 32)
                        .padding(.bottom, 60)
                    }
                }
            }
        }
        .navigationBarHidden(true)
    }

    // MARK: - Checkmark Circle

    private var checkmarkCircle: some View {
        ZStack {
            Circle()
                .fill(Color.paper)
                .frame(width: 80, height: 80)
                .shadow(
                    color: Color.ink.opacity(T.elev2Shadow.color),
                    radius: T.elev2Shadow.blur,
                    x: 0,
                    y: T.elev2Shadow.y
                )
                .overlay(
                    Circle()
                        .stroke(Color.ink, lineWidth: 2.5)
                )

            Canvas { context, size in
                var path = Path()
                let s = size.width / 80
                path.move(to: CGPoint(x: 10 * s + (size.width - 80 * s) / 2,
                                      y: 40 * s + (size.height - 80 * s) / 2))
                path.addLine(to: CGPoint(x: 28 * s + (size.width - 80 * s) / 2,
                                         y: 56 * s + (size.height - 80 * s) / 2))
                path.addLine(to: CGPoint(x: 52 * s + (size.width - 80 * s) / 2,
                                         y: 24 * s + (size.height - 80 * s) / 2))
                context.stroke(
                    path,
                    with: .color(.ink),
                    style: StrokeStyle(lineWidth: 2.4, lineCap: .round, lineJoin: .round)
                )
            }
            .frame(width: 80, height: 80)
        }
    }

    // MARK: - Shipping Card

    private var shippingCard: some View {
        VStack(alignment: .leading, spacing: T.s3) {
            Text("SHIPPING")
                .font(TFont.monoS)
                .foregroundColor(.inkSoft)
                .tracking(1.0)
                .textCase(.uppercase)

            Text("Italy, 2026 + 2 more")
                .font(TFont.sans(17, weight: .medium))
                .foregroundColor(.ink)

            HStack(spacing: 0) {
                Text("Estimated delivery by ")
                    .font(TFont.caption)
                    .foregroundColor(.inkSoft)
                Text("18 May")
                    .font(TFont.sans(13, weight: .medium))
                    .foregroundColor(.ink)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(T.s4)
        .background(Color.paper)
        .overlay(
            RoundedRectangle(cornerRadius: T.rL)
                .stroke(Color.ink, lineWidth: 1.5)
        )
        .clipShape(RoundedRectangle(cornerRadius: T.rL))
    }
}

#Preview {
    CheckoutSuccessView()
}
