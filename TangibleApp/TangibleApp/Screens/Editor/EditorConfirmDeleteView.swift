import SwiftUI

struct EditorConfirmDeleteView: View {
    var onDelete: () -> Void = {}
    var onCancel: () -> Void = {}

    var body: some View {
        ZStack {
            // Blurred spread behind
            TSpread(
                layout: .hero,
                width: 280,
                photoSet: "italy",
                photoStartIndex: 0
            )
            .opacity(0.4)
            .blur(radius: 0.5)

            // Dark backdrop
            Color.ink.opacity(0.4)
                .ignoresSafeArea()

            // Confirmation card
            confirmCard
        }
    }

    // MARK: - Confirm Card

    private var confirmCard: some View {
        VStack(spacing: 0) {
            // Title
            Text("Delete spread 7?")
                .font(TFont.serif(22))
                .foregroundColor(.ink)
                .multilineTextAlignment(.center)
                .padding(.bottom, T.s3)

            // Body text
            Text("3 photos will go back to your shortlist. This is undoable.")
                .font(TFont.body)
                .foregroundColor(.inkSoft)
                .multilineTextAlignment(.center)
                .padding(.bottom, T.s5)

            // Buttons
            HStack(spacing: 10) {
                TButton(label: "Cancel", variant: .secondary, full: true, action: onCancel)

                Button(action: onDelete) {
                    Text("Delete")
                        .font(TFont.sans(17, weight: .medium))
                        .foregroundColor(.paper)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(Color.ochre)
                        .clipShape(Capsule())
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, T.s7)
        .padding(.vertical, T.s7)
        .background(Color.paper)
        .clipShape(RoundedRectangle(cornerRadius: T.rL))
        .shadow(color: Color.ink.opacity(0.18), radius: 24, x: 0, y: 8)
        .padding(.horizontal, T.s5)
    }
}

// MARK: - Missing spacing token fallback
private extension T {
    static let s7: CGFloat = 28
}

#Preview {
    EditorConfirmDeleteView()
}
