import SwiftUI

struct DashAccountDrawer: View {
    @Environment(\.dismiss) private var dismiss

    private struct MenuItem: Identifiable {
        let id = UUID()
        let label: String
        let value: String?
    }

    private let menuItems: [MenuItem] = [
        MenuItem(label: "Profile",           value: "Sarah Mendes"),
        MenuItem(label: "Saved addresses",   value: "2 addresses"),
        MenuItem(label: "Payment methods",   value: "Visa · 4424"),
        MenuItem(label: "Order history",     value: "1 book"),
        MenuItem(label: "Notifications",     value: "On"),
        MenuItem(label: "Help & support",    value: nil),
    ]

    var body: some View {
        VStack(spacing: 0) {
            // Close button row
            HStack {
                Spacer()
                Button(action: { dismiss() }) {
                    ZStack {
                        Circle()
                            .fill(Color.paperWarm)
                            .frame(width: 36, height: 36)
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.ink)
                    }
                }
            }
            .padding(.horizontal, T.s5)
            .padding(.top, T.s4)
            .padding(.bottom, T.s4)

            // Avatar + name header
            VStack(spacing: T.s2) {
                ZStack {
                    Circle()
                        .fill(Color.paperWarm)
                        .frame(width: 56, height: 56)
                        .overlay(Circle().stroke(Color.hairline, lineWidth: 1))
                    Text("S")
                        .font(TFont.serif(22))
                        .foregroundColor(.ink)
                }

                Text("Sarah Mendes")
                    .font(TFont.serif(20))
                    .foregroundColor(.ink)

                Text("sarah@me.com")
                    .font(TFont.caption)
                    .foregroundColor(.inkSoft)
            }
            .frame(maxWidth: .infinity)
            .padding(.bottom, T.s5)

            // Hairline divider
            Rectangle()
                .fill(Color.hairline)
                .frame(height: 1)
                .padding(.horizontal, T.s5)

            // Menu items
            VStack(spacing: 0) {
                ForEach(menuItems) { item in
                    menuRow(item)
                    Rectangle()
                        .fill(Color.hairline)
                        .frame(height: 1)
                        .padding(.horizontal, T.s5)
                }
            }
            .padding(.top, T.s1)

            Spacer()

            // Footer
            VStack(spacing: T.s2) {
                Button(action: {}) {
                    Text("Log out")
                        .font(TFont.body)
                        .foregroundColor(.ink)
                        .underline()
                }

                Text("TANGIBLE · v2.4")
                    .font(TFont.monoS)
                    .tracking(1.0)
                    .foregroundColor(.inkSoft)
            }
            .padding(.bottom, 40)
        }
        .background(Color.paper)
    }

    private func menuRow(_ item: MenuItem) -> some View {
        HStack(spacing: T.s3) {
            VStack(alignment: .leading, spacing: 2) {
                Text(item.label)
                    .font(TFont.sans(17, weight: .regular))
                    .foregroundColor(.ink)
                if let value = item.value {
                    Text(value)
                        .font(TFont.caption)
                        .foregroundColor(.inkSoft)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.inkSoft)
        }
        .padding(.horizontal, T.s5)
        .padding(.vertical, T.s4)
        .contentShape(Rectangle())
        .onTapGesture {}
    }
}

#Preview {
    DashAccountDrawer()
}
