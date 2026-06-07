import SwiftUI

struct TBottomSheet<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        VStack(spacing: 0) {
            // Drag handle
            Capsule()
                .fill(Color.hairline)
                .frame(width: 36, height: 4)
                .padding(.top, T.s3)
                .padding(.bottom, T.s3)

            content
        }
        .frame(maxWidth: .infinity)
        .background(Color.paper)
        .clipShape(
            UnevenRoundedRectangle(
                topLeadingRadius: T.rXL,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: T.rXL
            )
        )
        .shadow(
            color: Color.ink.opacity(0.12),
            radius: 24,
            x: 0,
            y: -2
        )
    }
}
