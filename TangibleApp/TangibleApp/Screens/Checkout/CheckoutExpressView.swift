import SwiftUI

struct CheckoutExpressView: View {
    var onBack: () -> Void = {}
    var onPlaceOrder: () -> Void = {}

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.paper.ignoresSafeArea()

            // Scrollable content
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    // Spacer for header + order summary bar
                    Color.clear.frame(height: 252)

                    VStack(alignment: .leading, spacing: T.s5) {
                        // Apple Pay button
                        Button(action: onPlaceOrder) {
                            HStack(spacing: T.s2) {
                                Image(systemName: "apple.logo")
                                    .font(.system(size: 18, weight: .medium))
                                    .foregroundColor(.paper)
                                Text("Pay")
                                    .font(TFont.sans(17, weight: .medium))
                                    .foregroundColor(.paper)
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(Color.ink)
                            .clipShape(RoundedRectangle(cornerRadius: T.rPill))
                        }
                        .buttonStyle(.plain)

                        Text("Ship to home · 5–7 days")
                            .font(TFont.caption)
                            .foregroundColor(.inkSoft)
                            .frame(maxWidth: .infinity, alignment: .center)

                        // OR divider
                        Text("OR USE SAVED CARD")
                            .font(TFont.monoS)
                            .foregroundColor(.inkSoft)
                            .tracking(1.0)
                            .textCase(.uppercase)
                            .frame(maxWidth: .infinity, alignment: .center)

                        // Saved card row
                        savedCardRow

                        // Different method link
                        Button(action: {}) {
                            Text("Use a different method")
                                .font(TFont.sans(15))
                                .foregroundColor(.ink)
                                .underline()
                        }
                        .buttonStyle(.plain)
                        .frame(maxWidth: .infinity, alignment: .center)

                        // Shipping section
                        shippingSection
                    }
                    .padding(.horizontal, T.s5)

                    Color.clear.frame(height: 120)
                }
            }

            // Fixed header (includes order summary bar)
            header

            // Sticky footer
            stickyFooter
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

                Text("Checkout")
                    .font(TFont.serif(28))
                    .foregroundColor(.ink)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, T.s5)
            .padding(.top, 47)
            .padding(.bottom, T.s4)
            .background(Color.paper)

            // Order summary bar
            orderSummaryBarFixed
        }
        .frame(maxHeight: .infinity, alignment: .top)
    }

    private var orderSummaryBarFixed: some View {
        VStack(spacing: 0) {
            HStack(spacing: T.s3) {
                // Mini book covers stacked
                ZStack {
                    TPhotoPlaceholder(set: "wedding", index: 0, width: 40, height: 56, radius: T.rS)
                        .offset(x: 8, y: 3)
                    TPhotoPlaceholder(set: "kid", index: 0, width: 40, height: 56, radius: T.rS)
                        .offset(x: 4, y: 1.5)
                    TPhotoPlaceholder(set: "italy", index: 0, width: 40, height: 56, radius: T.rS)
                        .offset(x: 0, y: 0)
                }
                .frame(width: 64, height: 60)

                VStack(alignment: .leading, spacing: 2) {
                    Text("3 books")
                        .font(TFont.sans(17, weight: .medium))
                        .foregroundColor(.ink)
                    Text("incl. shipping & tax")
                        .font(TFont.caption)
                        .foregroundColor(.inkSoft)
                }

                Spacer()

                Text("£232")
                    .font(TFont.serif(22))
                    .foregroundColor(.ink)
                    .monospacedDigit()
            }
            .padding(.horizontal, T.s5)
            .padding(.vertical, T.s4)
            .background(Color.paperWarm)

            Rectangle()
                .fill(Color.hairline)
                .frame(height: 1)
        }
    }

    // MARK: - Saved Card Row

    private var savedCardRow: some View {
        HStack(spacing: T.s3) {
            // VISA chip
            ZStack {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.ink)
                    .frame(width: 36, height: 24)
                Text("VISA")
                    .font(TFont.mono(9, weight: .semibold))
                    .foregroundColor(.paper)
                    .tracking(0.6)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text("•••• 4242")
                    .font(TFont.sans(15, weight: .medium))
                    .foregroundColor(.ink)
                Text("exp 09/27")
                    .font(TFont.caption)
                    .foregroundColor(.inkSoft)
            }

            Spacer()

            // Selected radio
            ZStack {
                Circle()
                    .fill(Color.ink)
                    .frame(width: 20, height: 20)
                Image(systemName: "checkmark")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.paper)
            }
        }
        .padding(14)
        .background(Color.paperWarm)
        .overlay(
            RoundedRectangle(cornerRadius: T.rM)
                .stroke(Color.ink, lineWidth: 1.5)
        )
        .clipShape(RoundedRectangle(cornerRadius: T.rM))
    }

    // MARK: - Shipping Section

    private var shippingSection: some View {
        VStack(alignment: .leading, spacing: T.s3) {
            HStack {
                Text("SHIP TO")
                    .font(TFont.monoS)
                    .foregroundColor(.inkSoft)
                    .tracking(1.0)
                    .textCase(.uppercase)

                Spacer()

                Button(action: {}) {
                    Text("Edit")
                        .font(TFont.sans(13))
                        .foregroundColor(.ink)
                        .underline()
                }
                .buttonStyle(.plain)
            }

            Text("Sarah Mendes\n14 Park Road, London E8 3AQ")
                .font(TFont.sans(15))
                .foregroundColor(.ink)
                .lineSpacing(4)
        }
        .padding(14)
        .overlay(
            RoundedRectangle(cornerRadius: T.rM)
                .stroke(
                    style: StrokeStyle(lineWidth: 1, dash: [5, 4])
                )
                .foregroundColor(.hairline)
        )
    }

    // MARK: - Sticky Footer

    private var stickyFooter: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(Color.hairline)
                .frame(height: 1)

            VStack(spacing: T.s3) {
                TButton(
                    label: "Place order · £232",
                    variant: .primary,
                    full: true,
                    action: onPlaceOrder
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
    CheckoutExpressView()
}
