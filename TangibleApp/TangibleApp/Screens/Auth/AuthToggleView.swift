import SwiftUI

struct AuthToggleView: View {
    var onDismiss: () -> Void = {}
    var onSuccess: () -> Void = {}

    @State private var activeTab: String = "signup"
    @State private var emailText: String = ""
    @State private var passwordText: String = ""
    @State private var emailUpdates: Bool = true

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.paper.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {

                    // Back button
                    Button(action: onDismiss) {
                        HStack(spacing: 6) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 14, weight: .medium))
                            Text("Back")
                                .font(TFont.sans(15, weight: .medium))
                        }
                        .foregroundColor(.ink)
                    }
                    .padding(.top, 56)
                    .padding(.bottom, 20)

                    // Title
                    Text("Save your book")
                        .font(TFont.displayL)
                        .foregroundColor(.ink)
                        .padding(.bottom, T.s2)

                    // Subtitle
                    Text("We'll keep your draft for 30 days while you decide.")
                        .font(TFont.body)
                        .foregroundColor(.inkSoft)
                        .padding(.bottom, T.s4)

                    // Tab toggle
                    HStack(spacing: 4) {
                        tabButton(label: "Log in", id: "login")
                        tabButton(label: "Sign up", id: "signup")
                    }
                    .padding(4)
                    .background(Color.paperWarm)
                    .clipShape(Capsule())
                    .padding(.bottom, T.s5)

                    // Email field
                    authField(label: "EMAIL", placeholder: "you@email.com", value: emailText)
                        .padding(.bottom, T.s3)

                    // Password field
                    authField(label: "PASSWORD", placeholder: "At least 8 characters", value: passwordText, secure: true)
                        .padding(.bottom, T.s4)

                    // Checkbox row
                    Button(action: { emailUpdates.toggle() }) {
                        HStack(spacing: T.s2) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(emailUpdates ? Color.ink : Color.clear)
                                    .frame(width: 18, height: 18)
                                RoundedRectangle(cornerRadius: 4)
                                    .stroke(Color.ink, lineWidth: 1.5)
                                    .frame(width: 18, height: 18)
                                if emailUpdates {
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 11, weight: .bold))
                                        .foregroundColor(.paper)
                                }
                            }
                            Text("Email me about my orders")
                                .font(TFont.caption)
                                .foregroundColor(.inkSoft)
                        }
                    }
                    .buttonStyle(.plain)
                    .padding(.bottom, T.s4)

                    // Primary button
                    TButton(
                        label: activeTab == "signup" ? "Create account" : "Log in",
                        variant: .primary,
                        full: true,
                        action: onSuccess
                    )
                    .padding(.bottom, T.s4)

                    // Divider with "or"
                    orDivider()
                        .padding(.bottom, T.s4)

                    // Apple Sign-In
                    Button(action: {}) {
                        HStack(spacing: T.s2) {
                            Image(systemName: "apple.logo")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.paper)
                            Text("Continue with Apple")
                                .font(TFont.sans(17, weight: .medium))
                                .foregroundColor(.paper)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.ink)
                        .clipShape(Capsule())
                    }
                    .padding(.bottom, T.s3)

                    // Google Sign-In
                    Button(action: {}) {
                        HStack(spacing: T.s2) {
                            Text("G")
                                .font(TFont.sans(18, weight: .medium))
                                .foregroundColor(.ink)
                            Text("Continue with Google")
                                .font(TFont.sans(17, weight: .medium))
                                .foregroundColor(.ink)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.clear)
                        .overlay(
                            Capsule()
                                .stroke(Color.ink, lineWidth: 1.5)
                        )
                        .clipShape(Capsule())
                    }
                    .padding(.bottom, T.s8)

                    // Home indicator spacer
                    Capsule()
                        .fill(Color.ink.opacity(0.18))
                        .frame(width: 134, height: 5)
                        .frame(maxWidth: .infinity)
                        .padding(.bottom, 8)
                }
                .padding(.horizontal, T.s5)
            }
        }
        .background(Color.paper.ignoresSafeArea())
    }

    @ViewBuilder
    private func tabButton(label: String, id: String) -> some View {
        let isActive = activeTab == id
        Button(action: { activeTab = id }) {
            Text(label)
                .font(TFont.sans(15, weight: .medium))
                .foregroundColor(isActive ? .paper : .inkSoft)
                .frame(maxWidth: .infinity)
                .frame(height: 36)
                .background(isActive ? Color.ink : Color.clear)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private func authField(label: String, placeholder: String, value: String, secure: Bool = false) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(TFont.mono(10, weight: .semibold))
                .tracking(1.0)
                .foregroundColor(.inkSoft)

            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: T.rM)
                    .fill(Color.paperWarm)
                    .overlay(
                        RoundedRectangle(cornerRadius: T.rM)
                            .stroke(Color.hairline, lineWidth: 1)
                    )
                    .frame(height: 52)

                Text(value.isEmpty ? placeholder : value)
                    .font(TFont.body)
                    .foregroundColor(value.isEmpty ? .inkGhost : .ink)
                    .padding(.horizontal, T.s4)
            }
            .frame(height: 52)
        }
    }

    @ViewBuilder
    private func orDivider() -> some View {
        HStack(spacing: T.s3) {
            Rectangle()
                .fill(Color.hairline)
                .frame(height: 1)
            Text("or")
                .font(TFont.monoS)
                .foregroundColor(.inkSoft)
            Rectangle()
                .fill(Color.hairline)
                .frame(height: 1)
        }
    }
}

#Preview {
    AuthToggleView()
}
