import SwiftUI

struct OnbDoneView: View {
    var onSelectBook: (Book) -> Void = { _ in }

    private let featuredBooks: [Book] = [MockData.italyBook, MockData.kaiBook]

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.paper.ignoresSafeArea()

            VStack(spacing: 0) {
                // Progress dots
                OnbDoneProgressDots(step: 4)
                    .padding(.top, 60)
                    .padding(.bottom, T.s4)

                // Header
                VStack(alignment: .leading, spacing: T.s2) {
                    TEyebrow(text: "DONE")
                        .padding(.bottom, T.s1)

                    Text("Pick a book to start.")
                        .font(TFont.displayL)
                        .foregroundColor(.ink)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, T.s5)
                .padding(.bottom, T.s4)

                // Book list
                ScrollView(showsIndicators: false) {
                    VStack(spacing: T.s4) {
                        ForEach(featuredBooks) { book in
                            bookCard(book: book)
                        }

                        // "Start from scratch" dashed card
                        Button(action: {}) {
                            HStack(spacing: T.s3) {
                                Text("+")
                                    .font(TFont.sans(24, weight: .medium))
                                    .foregroundColor(.ink)
                                Text("Start from scratch")
                                    .font(TFont.sans(17, weight: .medium))
                                    .foregroundColor(.ink)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .overlay(
                                RoundedRectangle(cornerRadius: T.rL)
                                    .stroke(
                                        style: StrokeStyle(lineWidth: 1.5, dash: [6, 4])
                                    )
                                    .foregroundColor(.ink)
                            )
                        }
                        .buttonStyle(.plain)

                        Spacer(minLength: 100)
                    }
                    .padding(.horizontal, T.s5)
                }
            }

            // Home indicator
            VStack(spacing: 0) {
                Capsule()
                    .fill(Color.ink.opacity(0.18))
                    .frame(width: 134, height: 5)
                    .padding(.bottom, 8)
            }
            .background(Color.paper)
        }
    }

    @ViewBuilder
    private func bookCard(book: Book) -> some View {
        let isRecommended = book.status == .new
        let metaText = book.id == MockData.italyBook.id
            ? "214 photos · Aug 4–12, 2026"
            : "388 photos · Jan 1–Dec 31, 2024"

        VStack(alignment: .leading, spacing: T.s2) {
            Button(action: { onSelectBook(book) }) {
                ZStack(alignment: .bottomLeading) {
                    // Photo fill background
                    TPhotoFill(set: book.photoSetKey, index: book.coverPhotoId % 12)
                        .frame(maxWidth: .infinity)
                        .frame(height: 200)

                    // Gradient overlay
                    LinearGradient(
                        stops: [
                            .init(color: .clear, location: 0.5),
                            .init(color: Color.ink.opacity(0.55), location: 1.0)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )

                    // Book title bottom-left
                    Text(book.title)
                        .font(TFont.serif(36))
                        .foregroundColor(.paper)
                        .padding(.leading, T.s4)
                        .padding(.bottom, T.s4)

                    // Recommended pill top-left
                    if isRecommended {
                        VStack {
                            HStack {
                                Text("RECOMMENDED")
                                    .font(TFont.mono(10, weight: .semibold))
                                    .tracking(0.8)
                                    .foregroundColor(.ochre)
                                    .padding(.vertical, 4)
                                    .padding(.horizontal, T.s2)
                                    .background(Color.paper)
                                    .clipShape(Capsule())
                                    .padding(T.s3)
                                Spacer()
                            }
                            Spacer()
                        }
                    }
                }
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: T.rL))
                .overlay(
                    RoundedRectangle(cornerRadius: T.rL)
                        .stroke(isRecommended ? Color.ochre : Color.clear, lineWidth: 2)
                )
            }
            .buttonStyle(.plain)

            // Caption below card
            Text(metaText)
                .font(TFont.caption)
                .foregroundColor(.inkSoft)
                .padding(.horizontal, T.s1)
        }
    }
}

private struct OnbDoneProgressDots: View {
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
    OnbDoneView()
}
