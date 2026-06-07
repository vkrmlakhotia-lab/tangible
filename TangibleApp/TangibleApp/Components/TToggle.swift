import SwiftUI

struct TToggle: View {
    @Binding var isOn: Bool
    var label: String
    var subLabel: String? = nil

    var body: some View {
        HStack(spacing: T.s3) {
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(TFont.sans(17, weight: .medium))
                    .foregroundColor(.ink)
                if let sub = subLabel {
                    Text(sub)
                        .font(TFont.caption)
                        .foregroundColor(.inkSoft)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // Custom toggle track
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(isOn ? Color.ink : Color.hairline)
                    .frame(width: 48, height: 28)

                Circle()
                    .fill(Color.paper)
                    .frame(width: 24, height: 24)
                    .shadow(color: Color.ink.opacity(0.15), radius: 3, x: 0, y: 1)
                    .offset(x: isOn ? 22 : 2)
                    .animation(.easeInOut(duration: 0.2), value: isOn)
            }
            .onTapGesture {
                withAnimation(.easeInOut(duration: 0.2)) {
                    isOn.toggle()
                }
            }
        }
    }
}
