import SwiftUI

struct DashBookshelfView: View {
    @State private var showAccountDrawer = false

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.paperWarm.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    // Spacer for fixed header
                    Color.clear.frame(height: 116)

                    // Just Made section
                    sectionLabel("JUST MADE")
                        .padding(.horizontal, T.s5)
                        .padding(.bottom, T.s4)

                    justMadeShelf
                        .padding(.horizontal, T.s5)
                    shelfLine
                        .padding(.bottom, T.s5)

                    // Drafts section
                    sectionLabel("DRAFTS · 2")
                        .padding(.horizontal, T.s5)
                        .padding(.bottom, T.s4)

                    draftsShelf
                        .padding(.horizontal, T.s5)
                    shelfLine
                        .padding(.bottom, T.s5)

                    // Order again section
                    sectionLabel("ORDER AGAIN · 1")
                        .padding(.horizontal, T.s5)
                        .padding(.bottom, T.s4)

                    orderAgainShelf
                        .padding(.horizontal, T.s5)
                    shelfLine

                    // Bottom padding for CTA
                    Color.clear.frame(height: 100)
                }
            }

            // Fixed header
            header

            // Bottom bar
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
                Button(action: { showAccountDrawer = true }) {
                    ZStack {
                        Circle()
                            .fill(Color.paperWarm)
                            .frame(width: 36, height: 36)
                            .overlay(Circle().stroke(Color.hairline, lineWidth: 1))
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
            .background(Color.paperWarm)
        }
        .frame(maxHeight: .infinity, alignment: .top)
    }

    // MARK: - Shelves

    private var justMadeShelf: some View {
        VStack(alignment: .leading, spacing: T.s2) {
            TBookCover(
                photoSet: "italy",
                photoIndex: 0,
                width: 104,
                height: 140,
                badge: "NEW"
            )

            Text("Italy")
                .font(TFont.serif(15))
                .foregroundColor(.ink)
            Text("2026")
                .font(TFont.caption)
                .foregroundColor(.inkSoft)
        }
    }

    private var draftsShelf: some View {
        HStack(alignment: .bottom, spacing: T.s4) {
            // Kai's first year
            VStack(alignment: .leading, spacing: T.s2) {
                TBookCover(
                    photoSet: "kid",
                    photoIndex: 100,
                    width: 84,
                    height: 114,
                    badge: "DRAFT"
                )
                Text("Kai's first year")
                    .font(TFont.serif(13))
                    .foregroundColor(.ink)
                    .lineLimit(1)
                Text("25d left")
                    .font(TFont.caption)
                    .foregroundColor(.inkSoft)
            }

            // Camping weekend
            VStack(alignment: .leading, spacing: T.s2) {
                TBookCover(
                    photoSet: "italy",
                    photoIndex: 200,
                    width: 84,
                    height: 114,
                    badge: "DRAFT",
                    warn: true
                )
                Text("Camping")
                    .font(TFont.serif(13))
                    .foregroundColor(.ink)
                Text("! 2d left")
                    .font(TFont.monoS)
                    .foregroundColor(.ochre)
            }

            Spacer()
        }
    }

    private var orderAgainShelf: some View {
        VStack(alignment: .leading, spacing: T.s2) {
            TBookCover(
                photoSet: "wedding",
                photoIndex: 300,
                width: 84,
                height: 114,
                badge: "ORDERED",
                dim: true
            )
            Text("Wedding / 2025")
                .font(TFont.serif(13))
                .foregroundColor(.ink)
                .lineLimit(1)
            Text("Ordered")
                .font(TFont.caption)
                .foregroundColor(.inkSoft)
        }
    }

    // MARK: - Shelf Line

    private var shelfLine: some View {
        Rectangle()
            .fill(Color.ink)
            .frame(height: 1)
            .padding(.horizontal, T.s5)
            .shadow(color: Color.ink.opacity(0.18), radius: 4, x: 0, y: 4)
            .padding(.bottom, T.s5)
    }

    // MARK: - Section Label

    private func sectionLabel(_ title: String) -> some View {
        Text(title)
            .font(TFont.monoS)
            .tracking(1.0)
            .foregroundColor(.inkSoft)
            .textCase(.uppercase)
    }

    // MARK: - Bottom Bar

    private var bottomBar: some View {
        ZStack(alignment: .bottom) {
            LinearGradient(
                colors: [Color.paperWarm.opacity(0), Color.paperWarm],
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
    DashBookshelfView()
}
