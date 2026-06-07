import SwiftUI

struct CheckoutManualView: View {
    var onBack: () -> Void = {}
    var onContinue: () -> Void = {}

    @State private var email     = "sarah@me.com"
    @State private var fullName  = ""
    @State private var address   = ""
    @State private var city      = ""
    @State private var postcode  = ""
    @State private var country   = "United Kingdom"
    @State private var saveInfo  = false

    @FocusState private var focused: FormField?

    enum FormField: Hashable {
        case email, fullName, address, city, postcode
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.paper.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    // Spacer for header + compact order bar
                    Color.clear.frame(height: 240)

                    VStack(alignment: .leading, spacing: T.s4) {
                        // EMAIL
                        formField(
                            label: "EMAIL",
                            text: $email,
                            placeholder: "sarah@me.com",
                            field: .email,
                            trailingIcon: email.contains("@") ? "checkmark" : nil
                        )

                        // FULL NAME
                        formField(
                            label: "FULL NAME",
                            text: $fullName,
                            placeholder: "Jane Smith",
                            field: .fullName
                        )

                        // ADDRESS
                        formField(
                            label: "ADDRESS",
                            text: $address,
                            placeholder: "14 Park Road",
                            field: .address
                        )

                        // City + Postcode row
                        HStack(spacing: 10) {
                            formFieldInline(
                                label: "CITY",
                                text: $city,
                                placeholder: "London",
                                field: .city
                            )
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .layoutPriority(0.6)

                            formFieldInline(
                                label: "POSTCODE",
                                text: $postcode,
                                placeholder: "E8 3AQ",
                                field: .postcode
                            )
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .layoutPriority(0.4)
                        }

                        // COUNTRY
                        countryField

                        // Save checkbox
                        Button(action: { saveInfo.toggle() }) {
                            HStack(spacing: T.s2) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(saveInfo ? Color.ink : Color.paper)
                                        .frame(width: 18, height: 18)
                                    RoundedRectangle(cornerRadius: 4)
                                        .stroke(Color.ink, lineWidth: 1.5)
                                        .frame(width: 18, height: 18)
                                    if saveInfo {
                                        Image(systemName: "checkmark")
                                            .font(.system(size: 10, weight: .bold))
                                            .foregroundColor(.paper)
                                    }
                                }
                                Text("Save for next time")
                                    .font(TFont.sans(13))
                                    .foregroundColor(.ink)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, T.s5)

                    Color.clear.frame(height: 110)
                }
            }

            // Fixed header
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

                Text("Shipping")
                    .font(TFont.serif(28))
                    .foregroundColor(.ink)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, T.s5)
            .padding(.top, 47)
            .padding(.bottom, T.s3)
            .background(Color.paper)

            // Compact order summary bar
            compactOrderBar

            Rectangle()
                .fill(Color.hairline)
                .frame(height: 1)
        }
        .frame(maxHeight: .infinity, alignment: .top)
    }

    private var compactOrderBar: some View {
        HStack(spacing: T.s3) {
            ZStack {
                TPhotoPlaceholder(set: "wedding", index: 0, width: 34, height: 46, radius: T.rS)
                    .offset(x: 7, y: 2.5)
                TPhotoPlaceholder(set: "kid", index: 0, width: 34, height: 46, radius: T.rS)
                    .offset(x: 3.5, y: 1.2)
                TPhotoPlaceholder(set: "italy", index: 0, width: 34, height: 46, radius: T.rS)
            }
            .frame(width: 54, height: 50)

            VStack(alignment: .leading, spacing: 2) {
                Text("3 books")
                    .font(TFont.sans(15, weight: .medium))
                    .foregroundColor(.ink)
                Text("incl. shipping & tax")
                    .font(TFont.caption)
                    .foregroundColor(.inkSoft)
            }

            Spacer()

            Text("£232")
                .font(TFont.serif(20))
                .foregroundColor(.ink)
                .monospacedDigit()
        }
        .padding(.horizontal, T.s5)
        .padding(.vertical, 12)
        .background(Color.paperWarm)
    }

    // MARK: - Form Fields

    @ViewBuilder
    private func formField(
        label: String,
        text: Binding<String>,
        placeholder: String,
        field: FormField,
        trailingIcon: String? = nil
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(TFont.monoS)
                .foregroundColor(.inkSoft)
                .tracking(1.0)
                .textCase(.uppercase)

            HStack {
                TextField(placeholder, text: text)
                    .font(TFont.sans(15))
                    .foregroundColor(.ink)
                    .focused($focused, equals: field)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)

                if let icon = trailingIcon {
                    Image(systemName: icon)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.inkSoft)
                }
            }
            .padding(.horizontal, T.s4)
            .frame(height: 48)
            .background(Color.paper)
            .overlay(
                RoundedRectangle(cornerRadius: T.rM)
                    .stroke(focused == field ? Color.ink : Color.hairline, lineWidth: focused == field ? 1.5 : 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: T.rM))
        }
    }

    @ViewBuilder
    private func formFieldInline(
        label: String,
        text: Binding<String>,
        placeholder: String,
        field: FormField
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(TFont.monoS)
                .foregroundColor(.inkSoft)
                .tracking(1.0)
                .textCase(.uppercase)

            TextField(placeholder, text: text)
                .font(TFont.sans(15))
                .foregroundColor(.ink)
                .focused($focused, equals: field)
                .autocorrectionDisabled()
                .padding(.horizontal, T.s4)
                .frame(height: 48)
                .background(Color.paper)
                .overlay(
                    RoundedRectangle(cornerRadius: T.rM)
                        .stroke(focused == field ? Color.ink : Color.hairline, lineWidth: focused == field ? 1.5 : 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: T.rM))
        }
    }

    private var countryField: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("COUNTRY")
                .font(TFont.monoS)
                .foregroundColor(.inkSoft)
                .tracking(1.0)
                .textCase(.uppercase)

            HStack {
                Text(country)
                    .font(TFont.sans(15))
                    .foregroundColor(.ink)

                Spacer()

                Image(systemName: "chevron.down")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.inkSoft)
            }
            .padding(.horizontal, T.s4)
            .frame(height: 48)
            .background(Color.paper)
            .overlay(
                RoundedRectangle(cornerRadius: T.rM)
                    .stroke(Color.hairline, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: T.rM))
        }
    }

    // MARK: - Sticky Footer

    private var stickyFooter: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(Color.hairline)
                .frame(height: 1)

            TButton(
                label: "Continue · Shipping",
                variant: .primary,
                full: true,
                trailing: AnyView(
                    Image(systemName: "arrow.right")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.paper)
                ),
                action: onContinue
            )
            .padding(.horizontal, T.s5)
            .padding(.top, T.s4)
            .padding(.bottom, 34)
            .background(Color.paper)
        }
    }
}

#Preview {
    CheckoutManualView()
}
