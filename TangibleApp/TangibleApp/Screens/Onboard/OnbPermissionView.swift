import SwiftUI

struct OnbPermissionView: View {
    var onAllow: () -> Void = {}
    var onLimited: () -> Void = {}
    var onDeny: () -> Void = {}

    var body: some View {
        ZStack {
            // Backdrop
            Color.ink.opacity(0.32)
                .ignoresSafeArea()

            // Progress dots at top
            VStack {
                OnbProgressDots(step: 2)
                    .padding(.top, 60)
                Spacer()
            }

            // Centered permission dialog
            VStack(spacing: 0) {
                // Title
                Text("\u{201C}Tangible\u{201D} Would Like to Access\nYour Photos")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.ink)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, T.s4)
                    .padding(.top, T.s5)
                    .padding(.bottom, T.s3)

                // Body
                Text("So we can read your library and build a book draft for you.")
                    .font(.system(size: 13))
                    .foregroundColor(.inkSoft)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, T.s4)
                    .padding(.bottom, T.s4)

                // Full-width divider
                Rectangle()
                    .fill(Color.hairline)
                    .frame(height: 0.5)

                // Allow Full Access
                Button(action: onAllow) {
                    Text("Allow Full Access")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.ochre)
                        .frame(maxWidth: .infinity)
                        .frame(height: 44)
                }

                Rectangle()
                    .fill(Color.hairline)
                    .frame(height: 0.5)

                // Limit Access
                Button(action: onLimited) {
                    Text("Limit Access\u{2026}")
                        .font(.system(size: 17))
                        .foregroundColor(.ink)
                        .frame(maxWidth: .infinity)
                        .frame(height: 44)
                }

                Rectangle()
                    .fill(Color.hairline)
                    .frame(height: 0.5)

                // Don't Allow
                Button(action: onDeny) {
                    Text("Don\u{2019}t Allow")
                        .font(.system(size: 17))
                        .foregroundColor(.ink)
                        .frame(maxWidth: .infinity)
                        .frame(height: 44)
                }
            }
            .frame(width: 270)
            .background(
                Color.paperWarm.opacity(0.96)
                    .background(.ultraThinMaterial)
            )
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .shadow(
                color: Color.ink.opacity(T.elev2Shadow.color),
                radius: T.elev2Shadow.blur,
                x: 0,
                y: CGFloat(T.elev2Shadow.y)
            )
        }
    }
}

// Progress dots shared across onboarding screens
private struct OnbProgressDots: View {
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
    OnbPermissionView()
}
