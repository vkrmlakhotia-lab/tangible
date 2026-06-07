import SwiftUI

struct OnbPhotoOptionsView: View {
    var onNext: () -> Void = {}

    @State private var skipScreenshots: Bool = true
    @State private var skipBlurry: Bool = true
    @State private var skipDups: Bool = true
    @State private var includeSelfies: Bool = false

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.paper.ignoresSafeArea()

            VStack(spacing: 0) {
                // Progress dots
                OnbPhotoProgressDots(step: 2)
                    .padding(.top, 60)
                    .padding(.bottom, T.s4)

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 0) {

                        // Headline: "488 of 847" italic ochre + "\nphotos shortlisted"
                        (
                            Text("488 of 847")
                                .font(TFont.serif(32, italic: true))
                                .foregroundColor(.ochre)
                            + Text("\nphotos shortlisted")
                                .font(TFont.serif(32))
                                .foregroundColor(.ink)
                        )
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.bottom, T.s3)

                        // Subtitle
                        Text("We're skipping the obvious junk. Tap to override.")
                            .font(TFont.body)
                            .foregroundColor(.inkSoft)
                            .padding(.bottom, T.s5)

                        // Toggles
                        VStack(spacing: 0) {
                            TToggle(
                                isOn: $skipScreenshots,
                                label: "Skipping screenshots",
                                subLabel: "23 detected"
                            )
                            .padding(.vertical, T.s3)

                            Rectangle().fill(Color.hairline).frame(height: 1)

                            TToggle(
                                isOn: $skipBlurry,
                                label: "Skipping blurry photos",
                                subLabel: "Quality: medium"
                            )
                            .padding(.vertical, T.s3)

                            Rectangle().fill(Color.hairline).frame(height: 1)

                            TToggle(
                                isOn: $skipDups,
                                label: "Skipping near-duplicates",
                                subLabel: "41 detected"
                            )
                            .padding(.vertical, T.s3)

                            Rectangle().fill(Color.hairline).frame(height: 1)

                            TToggle(
                                isOn: $includeSelfies,
                                label: "Including selfies",
                                subLabel: "148 detected"
                            )
                            .padding(.vertical, T.s3)
                        }

                        Spacer(minLength: T.s8)
                    }
                    .padding(.horizontal, T.s5)
                    .padding(.top, T.s4)
                }

                // Bottom CTA
                VStack(spacing: 0) {
                    TButton(
                        label: "Continue",
                        variant: .primary,
                        full: true,
                        trailing: AnyView(
                            Image(systemName: "arrow.right")
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(.paper)
                        ),
                        action: onNext
                    )
                    .padding(.horizontal, T.s5)
                    .padding(.top, T.s4)

                    Capsule()
                        .fill(Color.ink.opacity(0.18))
                        .frame(width: 134, height: 5)
                        .padding(.top, T.s4)
                        .padding(.bottom, 8)
                }
                .background(Color.paper)
            }
        }
    }
}

private struct OnbPhotoProgressDots: View {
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
    OnbPhotoOptionsView()
}
