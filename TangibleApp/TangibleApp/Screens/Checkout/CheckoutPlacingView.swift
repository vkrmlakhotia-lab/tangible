import SwiftUI

struct CheckoutPlacingView: View {
    var onSuccess: () -> Void = {}

    @State private var rotation: Double = 0

    var body: some View {
        ZStack {
            Color.paper.ignoresSafeArea()

            VStack(spacing: T.s5) {
                Spacer()

                // Animated spinner
                ZStack {
                    // Track ring
                    Circle()
                        .stroke(Color.hairline, lineWidth: 3)
                        .frame(width: 56, height: 56)

                    // Animated ink arc
                    Circle()
                        .trim(from: 0, to: 0.28)
                        .stroke(Color.ink, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                        .frame(width: 56, height: 56)
                        .rotationEffect(Angle(degrees: rotation))
                }

                // Placing text
                Text("Placing your order…")
                    .font(TFont.serif(26))
                    .foregroundColor(.ink)
                    .multilineTextAlignment(.center)

                // Body copy
                Text("Don't close this screen. This usually takes a few seconds.")
                    .font(TFont.sans(15))
                    .foregroundColor(.inkSoft)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: 280)

                // Charging info
                HStack(spacing: 6) {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 11))
                        .foregroundColor(.inkSoft)
                    Text("CHARGING VISA •••• 4242 · £296")
                        .font(TFont.monoS)
                        .foregroundColor(.inkSoft)
                        .tracking(1.0)
                        .textCase(.uppercase)
                }
                .frame(maxWidth: .infinity, alignment: .center)

                Spacer()
            }
            .padding(.horizontal, T.s5)
        }
        .navigationBarHidden(true)
        .onAppear {
            withAnimation(.linear(duration: 0.8).repeatForever(autoreverses: false)) {
                rotation = 360
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                onSuccess()
            }
        }
    }
}

#Preview {
    CheckoutPlacingView()
}
