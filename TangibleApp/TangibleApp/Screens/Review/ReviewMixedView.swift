import SwiftUI

struct ReviewMixedView: View {
    var onBack: () -> Void = {}
    var onCheckout: () -> Void = {}

    @State var italyQty = 1
    @State var kaiQty = 1
    @State var weddingQty = 2

    private let italyBook   = MockData.italyBook
    private let kaiBook     = MockData.kaiBook
    private let weddingBook = MockData.weddingBook

    var totalBooks: Int { italyQty + kaiQty + weddingQty }

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.paper.ignoresSafeArea()

            // Scrollable content
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    // Spacer for fixed header
                    Color.clear.frame(height: 168)

                    // DRAFTS section
                    Text("DRAFTS · EDITABLE")
                        .font(TFont.monoS)
                        .foregroundColor(.inkSoft)
                        .tracking(1.0)
                        .textCase(.uppercase)
                        .padding(.horizontal, T.s5)
                        .padding(.bottom, T.s3)

                    VStack(spacing: T.s3) {
                        reviewItemCard(book: italyBook, type: "DRAFT", qty: $italyQty)
                        reviewItemCard(book: kaiBook,   type: "DRAFT", qty: $kaiQty)
                    }
                    .padding(.horizontal, T.s5)
                    .padding(.bottom, T.s5)

                    // REORDER section
                    Text("REORDER")
                        .font(TFont.monoS)
                        .foregroundColor(.inkSoft)
                        .tracking(1.0)
                        .textCase(.uppercase)
                        .padding(.horizontal, T.s5)
                        .padding(.bottom, T.s3)

                    VStack(spacing: T.s3) {
                        reviewItemCard(book: weddingBook, type: "REORDER", qty: $weddingQty)
                    }
                    .padding(.horizontal, T.s5)

                    Color.clear.frame(height: 140)
                }
            }

            // Fixed header
            header

            // Sticky footer
            subtotalFooter
        }
        .ignoresSafeArea(edges: .bottom)
        .navigationBarHidden(true)
    }

    // MARK: - Header

    private var header: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 4) {
                Button(action: onBack) {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.inkSoft)
                        Text("Back")
                            .font(TFont.caption)
                            .foregroundColor(.inkSoft)
                    }
                }
                .buttonStyle(.plain)
                .padding(.bottom, 4)

                Text("Review your order")
                    .font(TFont.serif(30))
                    .foregroundColor(.ink)

                Text("\(totalBooks) books ready to ship")
                    .font(TFont.sans(15))
                    .foregroundColor(.inkSoft)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, T.s5)
            .padding(.top, 47)
            .padding(.bottom, T.s5)
            .background(Color.paper)

            Rectangle()
                .fill(Color.hairline)
                .frame(height: 1)
        }
        .frame(maxHeight: .infinity, alignment: .top)
    }

    // MARK: - Subtotal Footer

    private var subtotalFooter: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(Color.hairline)
                .frame(height: 1)

            VStack(spacing: T.s4) {
                HStack(alignment: .center) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("SUBTOTAL · \(totalBooks) BOOKS")
                            .font(TFont.monoS)
                            .foregroundColor(.inkSoft)
                            .tracking(1.0)
                            .textCase(.uppercase)
                        Text("Shipping calculated at checkout")
                            .font(TFont.caption)
                            .foregroundColor(.inkSoft)
                    }

                    Spacer()

                    Text("£232")
                        .font(TFont.serif(26))
                        .foregroundColor(.ink)
                        .monospacedDigit()
                }
                .padding(.horizontal, T.s5)
                .padding(.top, T.s4)

                TButton(
                    label: "Continue to checkout",
                    variant: .primary,
                    full: true,
                    trailing: AnyView(
                        Image(systemName: "arrow.right")
                            .font(.system(size: 15, weight: .medium))
                            .foregroundColor(.paper)
                    ),
                    action: onCheckout
                )
                .padding(.horizontal, T.s5)
                .padding(.bottom, 34)
            }
            .background(Color.paper)
        }
    }

    // MARK: - Review Item Card

    @ViewBuilder
    private func reviewItemCard(book: Book, type: String, qty: Binding<Int>) -> some View {
        let badgeText = (type == "REORDER") ? "ORDERED" : "DRAFT"

        HStack(alignment: .top, spacing: T.s3) {
            TBookCover(
                photoSet: book.photoSetKey,
                photoIndex: 0,
                width: 56,
                height: 74,
                badge: badgeText
            )

            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: T.s2) {
                    Text(type)
                        .font(TFont.mono(9, weight: .semibold))
                        .tracking(0.6)
                        .foregroundColor(.ink)
                        .padding(.vertical, 3)
                        .padding(.horizontal, 7)
                        .background(Color.paperDeep)
                        .clipShape(Capsule())

                    Text(book.title)
                        .font(TFont.sans(17, weight: .medium))
                        .foregroundColor(.ink)
                }

                Text(book.meta)
                    .font(TFont.caption)
                    .foregroundColor(.inkSoft)

                HStack(spacing: T.s3) {
                    Button(action: {}) {
                        Text("Edit")
                            .font(TFont.sans(13))
                            .foregroundColor(.ink)
                            .underline()
                    }
                    .buttonStyle(.plain)

                    Button(action: {}) {
                        Text("Remove")
                            .font(TFont.sans(13))
                            .foregroundColor(.ochre)
                    }
                    .buttonStyle(.plain)
                }
            }

            Spacer(minLength: 0)

            qtyStepper(qty: qty)
        }
        .padding(T.s4)
        .background(Color.paper)
        .overlay(
            RoundedRectangle(cornerRadius: T.rL)
                .stroke(Color.hairline, lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: T.rL))
    }

    // MARK: - Qty Stepper

    @ViewBuilder
    private func qtyStepper(qty: Binding<Int>) -> some View {
        HStack(spacing: 0) {
            Button(action: {
                if qty.wrappedValue > 1 { qty.wrappedValue -= 1 }
            }) {
                Text("−")
                    .font(TFont.sans(17, weight: .regular))
                    .foregroundColor(.ink)
                    .frame(width: 32, height: 32)
            }
            .buttonStyle(.plain)

            Text("\(qty.wrappedValue)")
                .font(TFont.sans(15, weight: .medium))
                .foregroundColor(.ink)
                .monospacedDigit()
                .frame(minWidth: 20)

            Button(action: { qty.wrappedValue += 1 }) {
                Text("+")
                    .font(TFont.sans(17, weight: .regular))
                    .foregroundColor(.ink)
                    .frame(width: 32, height: 32)
            }
            .buttonStyle(.plain)
        }
        .frame(height: 32)
        .overlay(
            RoundedRectangle(cornerRadius: T.rPill)
                .stroke(Color.ink, lineWidth: 1.5)
        )
    }
}

#Preview {
    ReviewMixedView()
}
