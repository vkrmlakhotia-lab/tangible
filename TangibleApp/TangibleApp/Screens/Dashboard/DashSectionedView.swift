import SwiftUI

struct DashSectionedView: View {
    var onOpenBook: (Book) -> Void = { _ in }

    @State private var showAccountDrawer = false
    @State private var showEditor = false
    @State private var selectedBook: Book? = nil

    private let drafts: [Book] = [MockData.kaiBook, MockData.campingBook]
    private let ordered: [Book] = [MockData.weddingBook]
    private let heroBook: Book = MockData.italyBook

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.paper.ignoresSafeArea()

            // Scrollable content
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    // Spacer for fixed header
                    Color.clear.frame(height: 116)

                    // Hero card
                    heroCard
                        .padding(.horizontal, T.s5)
                        .padding(.bottom, T.s5)

                    // Drafts section
                    sectionLabel("DRAFTS", count: drafts.count)
                        .padding(.horizontal, T.s5)
                        .padding(.bottom, T.s3)

                    VStack(spacing: T.s2) {
                        ForEach(drafts) { book in
                            TDashRow(book: book) {
                                onOpenBook(book)
                            }
                        }
                    }
                    .padding(.horizontal, T.s5)
                    .padding(.bottom, T.s5)

                    // Order again section
                    sectionLabel("ORDER AGAIN", count: ordered.count)
                        .padding(.horizontal, T.s5)
                        .padding(.bottom, T.s3)

                    VStack(spacing: T.s2) {
                        ForEach(ordered) { book in
                            TDashRow(book: book) {
                                onOpenBook(book)
                            }
                        }
                    }
                    .padding(.horizontal, T.s5)

                    // Bottom padding for CTA bar
                    Color.clear.frame(height: 100)
                }
            }

            // Fixed header
            header
                .frame(maxWidth: .infinity, alignment: .leading)

            // Bottom CTA bar
            bottomBar
        }
        .ignoresSafeArea(edges: .bottom)
        .sheet(isPresented: $showAccountDrawer) {
            DashAccountDrawer()
        }
    }

    // MARK: - Header

    private var header: some View {
        VStack(spacing: 0) {
            HStack(spacing: T.s3) {
                // Avatar
                Button(action: { showAccountDrawer = true }) {
                    ZStack {
                        Circle()
                            .fill(Color.paperWarm)
                            .frame(width: 36, height: 36)
                            .overlay(
                                Circle()
                                    .stroke(Color.hairline, lineWidth: 1)
                            )
                        Text("S")
                            .font(TFont.serif(16))
                            .foregroundColor(.ink)
                    }
                }

                VStack(alignment: .leading, spacing: 1) {
                    Text("Hi, Sarah")
                        .font(TFont.sans(17, weight: .medium))
                        .foregroundColor(.ink)
                    Text("Your books")
                        .font(TFont.caption)
                        .foregroundColor(.inkSoft)
                }

                Spacer()

                Button(action: { showAccountDrawer = true }) {
                    Image(systemName: "line.3.horizontal")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.ink)
                }
            }
            .padding(.horizontal, T.s5)
            .padding(.top, 56)
            .padding(.bottom, T.s4)
            .background(Color.paper)
        }
        .frame(maxHeight: .infinity, alignment: .top)
    }

    // MARK: - Hero Card

    private var heroCard: some View {
        HStack(spacing: T.s4) {
            TBookCover(
                photoSet: "italy",
                photoIndex: 0,
                width: 64,
                height: 84,
                badge: "NEW"
            )

            VStack(alignment: .leading, spacing: 4) {
                TEyebrow(text: "JUST MADE", color: .ochre)

                Text("Italy, 2026")
                    .font(TFont.serif(22))
                    .foregroundColor(.ink)

                Text("41 spreads · ready to order")
                    .font(TFont.caption)
                    .foregroundColor(.inkSoft)

                TButton(label: "Order", variant: .primary, action: {
                    onOpenBook(heroBook)
                })
                .frame(height: 40)
                .scaleEffect(x: 1, y: 40.0 / 52.0, anchor: .center)
                .padding(.top, 4)
            }

            Spacer(minLength: 0)
        }
        .padding(T.s4)
        .background(Color.paperWarm)
        .overlay(
            RoundedRectangle(cornerRadius: T.rL)
                .stroke(Color.ochre, lineWidth: 2)
        )
        .clipShape(RoundedRectangle(cornerRadius: T.rL))
    }

    // MARK: - Section Label

    private func sectionLabel(_ title: String, count: Int) -> some View {
        HStack(spacing: T.s1) {
            Text(title)
                .font(TFont.monoS)
                .tracking(1.0)
                .foregroundColor(.ink)
                .textCase(.uppercase)
            Text("· \(count)")
                .font(TFont.monoS)
                .tracking(1.0)
                .foregroundColor(.inkSoft)
        }
    }

    // MARK: - Bottom Bar

    private var bottomBar: some View {
        ZStack(alignment: .bottom) {
            // Fade gradient
            LinearGradient(
                colors: [Color.paper.opacity(0), Color.paper],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 100)
            .allowsHitTesting(false)

            TButton(
                label: "Make a new book",
                variant: .secondary,
                full: true,
                trailing: AnyView(
                    Image(systemName: "plus")
                        .font(.system(size: 16, weight: .medium))
                )
            )
            .padding(.horizontal, T.s5)
            .padding(.bottom, 34)
        }
    }
}

#Preview {
    DashSectionedView()
}
