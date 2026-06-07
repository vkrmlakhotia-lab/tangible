import SwiftUI

struct AuthSheetView: View {
    var onSuccess: () -> Void = {}

    @State private var emailText: String = ""

    var body: some View {
        ZStack(alignment: .bottom) {
            // Backdrop
            Color.ink.opacity(0.32)
                .ignoresSafeArea()

            TBottomSheet {
                VStack(alignment: .leading, spacing: 0) {

                    // Title
                    Text("Almost there")
                        .font(TFont.serif(20, weight: .semibold))
                        .foregroundColor(.ink)
                        .padding(.bottom, 6)

                    // Subtitle
                    Text("Save your book to order it.")
                        .font(TFont.body)
                        .foregroundColor(.inkSoft)
                        .padding(.bottom, T.s4)

                    // Apple button
                    Button(action: onSuccess) {
                        HStack(spacing: T.s2) {
                            Image(systemName: "apple.logo")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.paper)
                            Text("Continue with Apple")
                                .font(TFont.sans(17, weight: .medium))
                                .foregroundColor(.paper)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(Color.ink)
                        .clipShape(Capsule())
                    }
                    .padding(.bottom, T.s3)

                    // Google button
                    Button(action: onSuccess) {
                        HStack(spacing: T.s2) {
                            Text("G")
                                .font(TFont.sans(18, weight: .medium))
                                .foregroundColor(.ink)
                            Text("Continue with Google")
                                .font(TFont.sans(17, weight: .medium))
                                .foregroundColor(.ink)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(Color.clear)
                        .overlay(Capsule().stroke(Color.ink, lineWidth: 1.5))
                        .clipShape(Capsule())
                    }
                    .padding(.bottom, T.s4)

                    // "or email" divider
                    HStack(spacing: T.s3) {
                        Rectangle().fill(Color.hairline).frame(height: 1)
                        Text("or email")
                            .font(TFont.monoS)
                            .foregroundColor(.inkSoft)
                        Rectangle().fill(Color.hairline).frame(height: 1)
                    }
                    .padding(.bottom, T.s3)

                    // Email field with "continue" link
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: T.rM)
                            .fill(Color.paperWarm)
                            .overlay(
                                RoundedRectangle(cornerRadius: T.rM)
                                    .stroke(Color.hairline, lineWidth: 1)
                            )
                            .frame(height: 52)

                        HStack {
                            Text(emailText.isEmpty ? "you@email.com" : emailText)
                                .font(TFont.body)
                                .foregroundColor(emailText.isEmpty ? .inkGhost : .ink)
                                .padding(.leading, T.s4)

                            Spacer()

                            Button(action: onSuccess) {
                                Text("continue")
                                    .font(TFont.sans(14, weight: .medium))
                                    .foregroundColor(.ochre)
                                    .padding(.trailing, T.s4)
                            }
                        }
                    }
                    .frame(height: 52)
                    .padding(.bottom, T.s2)

                    // Magic link caption
                    Text("We'll send you a magic link.")
                        .font(TFont.caption)
                        .foregroundColor(.inkSoft)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.bottom, T.s4)

                    // Context card
                    HStack(spacing: T.s3) {
                        TBookCover(
                            photoSet: "italy",
                            photoIndex: 0,
                            width: 44,
                            height: 56
                        )

                        VStack(alignment: .leading, spacing: 3) {
                            Text("Italy, 2026")
                                .font(TFont.sans(15, weight: .medium))
                                .foregroundColor(.ink)
                            Text("41 spreads · ready to order")
                                .font(TFont.caption)
                                .foregroundColor(.inkSoft)
                        }

                        Spacer()
                    }
                    .padding(.horizontal, T.s4)
                    .padding(.vertical, T.s3)
                    .background(Color.paperWarm)
                    .clipShape(RoundedRectangle(cornerRadius: T.rM))
                    .padding(.bottom, 34)
                }
                .padding(.horizontal, T.s5)
                .padding(.bottom, T.s2)
            }
        }
    }
}

#Preview {
    AuthSheetView()
}
