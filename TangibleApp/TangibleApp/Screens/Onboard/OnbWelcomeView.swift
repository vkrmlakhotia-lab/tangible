import SwiftUI

struct OnbWelcomeView: View {
    var onNext: () -> Void = {}

    @State private var currentStep: Int = 1

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.paper.ignoresSafeArea()

            VStack(spacing: 0) {
                // Progress dots
                OnbProgressDotsInline(step: currentStep)
                    .padding(.top, 60)
                    .padding(.bottom, T.s5)

                // Wordmark + scribble
                VStack(spacing: 6) {
                    TWordmark(size: 36)
                    TScribble(width: 56)
                }
                .padding(.bottom, T.s6)

                // Hero headline area
                Spacer()

                VStack(alignment: .leading, spacing: T.s4) {
                    // Composite headline using Text concatenation
                    (
                        Text("Turn your camera roll\ninto a ")
                            .font(TFont.serif(38))
                            .foregroundColor(.ink)
                        + Text("Tangible")
                            .font(TFont.serif(38, italic: true))
                            .foregroundColor(.ochre)
                        + Text(" keepsake.")
                            .font(TFont.serif(38))
                            .foregroundColor(.ink)
                    )
                    .fixedSize(horizontal: false, vertical: true)

                    Text("We read your photos and quietly assemble a printed book worth keeping. You approve every page.")
                        .font(TFont.body)
                        .foregroundColor(.inkSoft)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.horizontal, T.s5)

                Spacer()

                // Bottom section
                VStack(spacing: T.s3) {
                    TButton(
                        label: "Get started",
                        variant: .primary,
                        full: true,
                        action: onNext
                    )

                    Text("We'll ask to access your Photos next.")
                        .font(TFont.monoS)
                        .foregroundColor(.inkSoft)
                        .multilineTextAlignment(.center)
                        .textCase(.none)
                }
                .padding(.horizontal, T.s5)

                // Home indicator
                Capsule()
                    .fill(Color.ink.opacity(0.18))
                    .frame(width: 134, height: 5)
                    .padding(.top, T.s4)
                    .padding(.bottom, 8)
            }
        }
    }
}

// Inline progress dots used by OnbWelcomeView
private struct OnbProgressDotsInline: View {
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
    OnbWelcomeView()
}
