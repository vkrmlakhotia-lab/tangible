import SwiftUI

struct AuthSuccessView: View {
    var onOrder: () -> Void = {}
    var onDrafts: () -> Void = {}

    var body: some View {
        ZStack {
            Color.paper.ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                // Checkmark circle
                ZStack {
                    Circle()
                        .fill(Color.ink)
                        .frame(width: 96, height: 96)

                    Path { p in
                        p.move(to: CGPoint(x: 10, y: 20))
                        p.addLine(to: CGPoint(x: 18, y: 28))
                        p.addLine(to: CGPoint(x: 30, y: 12))
                    }
                    .stroke(
                        Color.paper,
                        style: StrokeStyle(lineWidth: 2.4, lineCap: .round, lineJoin: .round)
                    )
                    .frame(width: 40, height: 40)
                }
                .padding(.bottom, T.s4)

                // "Saved."
                Text("Saved.")
                    .font(TFont.displayL)
                    .foregroundColor(.ink)
                    .padding(.bottom, T.s3)

                // Body text with mixed weights
                Group {
                    Text("Italy, 2026 · 41 spreads\nYour draft expires in ")
                        .font(TFont.body)
                        .foregroundColor(.inkSoft)
                    + Text("30 days")
                        .font(TFont.sans(15, weight: .medium))
                        .foregroundColor(.ink)
                }
                .multilineTextAlignment(.center)
                .padding(.horizontal, T.s6)
                .padding(.bottom, T.s6)

                Spacer()

                // Buttons
                VStack(spacing: 10) {
                    TButton(
                        label: "Order this book",
                        variant: .primary,
                        full: true,
                        action: onOrder
                    )

                    TButton(
                        label: "Go to my drafts",
                        variant: .secondary,
                        full: true,
                        action: onDrafts
                    )
                }
                .padding(.horizontal, T.s5)
                .padding(.bottom, 34)
            }
        }
    }
}

#Preview {
    AuthSuccessView()
}
