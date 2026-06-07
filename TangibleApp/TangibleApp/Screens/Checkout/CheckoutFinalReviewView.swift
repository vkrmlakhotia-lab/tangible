import SwiftUI

struct CheckoutFinalReviewView: View {
    var onBack: () -> Void = {}
    var onPlace: () -> Void = {}

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.paper.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    Color.clear.frame(height: 152)

                    VStack(alignment: .leading, spacing: 0) {
                        // 3 BOOKS section label
                        Text("3 BOOKS")
                            .font(TFont.monoS)
                            .foregroundColor(.inkSoft)
                            .tracking(1.0)
                            .textCase(.uppercase)
                            .padding(.bottom, T.s3)

                        // Line items
                        lineItem(title: "Italy, 2026", price: "£74")
                        lineItemDivider
                        lineItem(title: "Kai's first year", price: "£100")
                        lineItemDivider
                        lineItem(title: "Wedding · 2025 (×2)", price: "£116")

                        // Separator
                        Rectangle()
                            .fill(Color.hairline)
                            .frame(height: 1)
                            .padding(.vertical, T.s4)

                        // SHIP TO row
                        detailRow(
                            label: "SHIP TO",
                            value: "Sarah Mendes · 14 Park Rd, London"
                        )
                        lineItemDivider

                        // DELIVERY row
                        detailRow(
                            label: "DELIVERY",
                            value: "Standard · by 18 May · £6"
                        )
                        lineItemDivider

                        // PAYMENT row
                        detailRow(
                            label: "PAYMENT",
                            value: "Visa •••• 4242"
                        )

                        // Totals section
                        Rectangle()
                            .fill(Color.ink)
                            .frame(height: 1.5)
                            .padding(.top, T.s4)
                            .padding(.bottom, T.s3)

                        totalsSection
                    }
                    .padding(.horizontal, T.s5)

                    Color.clear.frame(height: 130)
                }
            }

            // Fixed header
            headerView

            // Sticky footer
            stickyFooter
        }
        .ignoresSafeArea(edges: .bottom)
        .navigationBarHidden(true)
    }

    // MARK: - Header

    private var headerView: some View {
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

                Text("One last look")
                    .font(TFont.serif(28))
                    .foregroundColor(.ink)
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

    // MARK: - Line Items

    @ViewBuilder
    private func lineItem(title: String, price: String) -> some View {
        HStack {
            Text(title)
                .font(TFont.sans(15))
                .foregroundColor(.ink)
            Spacer()
            Text(price)
                .font(TFont.sans(15))
                .foregroundColor(.ink)
                .monospacedDigit()
        }
        .padding(.vertical, T.s3)
    }

    private var lineItemDivider: some View {
        Rectangle()
            .fill(Color.hairline)
            .frame(height: 1)
    }

    // MARK: - Detail Row

    @ViewBuilder
    private func detailRow(label: String, value: String) -> some View {
        HStack(alignment: .top, spacing: T.s3) {
            Text(label)
                .font(TFont.monoS)
                .foregroundColor(.inkSoft)
                .tracking(1.0)
                .textCase(.uppercase)
                .frame(width: 80, alignment: .leading)

            Text(value)
                .font(TFont.sans(15))
                .foregroundColor(.ink)
                .fixedSize(horizontal: false, vertical: true)

            Spacer()

            Button(action: {}) {
                Text("Edit")
                    .font(TFont.sans(13))
                    .foregroundColor(.ink)
                    .underline()
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, T.s3)
    }

    // MARK: - Totals Section

    private var totalsSection: some View {
        VStack(spacing: T.s2) {
            subtotalRow(label: "Subtotal", value: "£290")
            subtotalRow(label: "Shipping", value: "£6")
            subtotalRow(label: "Tax", value: "incl.")

            // Total
            HStack(alignment: .lastTextBaseline) {
                Text("Total")
                    .font(TFont.serif(22))
                    .foregroundColor(.ink)
                Spacer()
                Text("£296")
                    .font(TFont.serif(26))
                    .foregroundColor(.ink)
                    .monospacedDigit()
            }
            .padding(.top, T.s2)
        }
    }

    @ViewBuilder
    private func subtotalRow(label: String, value: String) -> some View {
        HStack {
            Text(label)
                .font(TFont.sans(15))
                .foregroundColor(.inkSoft)
            Spacer()
            Text(value)
                .font(TFont.sans(15))
                .foregroundColor(.inkSoft)
                .monospacedDigit()
        }
    }

    // MARK: - Sticky Footer

    private var stickyFooter: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(Color.hairline)
                .frame(height: 1)

            VStack(spacing: T.s3) {
                TButton(
                    label: "Place order · £296",
                    variant: .primary,
                    full: true,
                    action: onPlace
                )
                .padding(.horizontal, T.s5)
                .padding(.top, T.s4)

                HStack(spacing: 6) {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 12))
                        .foregroundColor(.inkSoft)
                    Text("SECURE CHECKOUT")
                        .font(TFont.monoS)
                        .foregroundColor(.inkSoft)
                        .tracking(1.0)
                        .textCase(.uppercase)
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.bottom, 34)
            }
            .background(Color.paper)
        }
    }
}

#Preview {
    CheckoutFinalReviewView()
}
