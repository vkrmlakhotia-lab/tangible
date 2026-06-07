import SwiftUI

struct EditorLayoutPickerView: View {
    var initialLayout: SpreadLayout = .quad
    var onSelect: (SpreadLayout) -> Void = { _ in }
    var onDismiss: () -> Void = {}

    @State private var selectedLayout: SpreadLayout = .quad

    let screenW: CGFloat = 393

    var body: some View {
        VStack(spacing: 0) {
            // Preview spread at top
            TSpread(
                layout: selectedLayout,
                width: screenW - 48,
                photoSet: "italy",
                photoStartIndex: 0
            )
            .padding(.horizontal, T.s5)
            .padding(.top, 30)
            .animation(.easeInOut(duration: 0.2), value: selectedLayout)

            Spacer()

            // Bottom tray
            bottomTray
        }
        .background(Color.paper)
        .onAppear { selectedLayout = initialLayout }
    }

    private var bottomTray: some View {
        VStack(alignment: .leading, spacing: T.s4) {
            // Tray top border
            Rectangle()
                .fill(Color.hairline)
                .frame(height: 1)

            Text("CHOOSE A LAYOUT")
                .font(TFont.monoS)
                .tracking(1.0)
                .foregroundColor(.inkSoft)
                .padding(.horizontal, T.s5)

            // Horizontal scroll of layout thumbnails
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: T.s3) {
                    ForEach(SpreadLayout.allCases, id: \.self) { layout in
                        layoutThumbnail(layout)
                    }
                }
                .padding(.horizontal, T.s5)
                .padding(.bottom, T.s1)
            }

            // Done button
            TButton(label: "Done", variant: .primary, full: true) {
                onSelect(selectedLayout)
                onDismiss()
            }
            .padding(.horizontal, T.s5)
            .padding(.bottom, 34)
        }
        .background(Color.paper)
    }

    private func layoutThumbnail(_ layout: SpreadLayout) -> some View {
        let isSelected = layout == selectedLayout

        return VStack(spacing: T.s1) {
            ZStack {
                RoundedRectangle(cornerRadius: T.rM)
                    .fill(isSelected ? Color.paperWarm : Color.paper)
                    .frame(width: 84, height: 48 + 12)

                TSpread(
                    layout: layout,
                    width: 72,
                    photoSet: "italy",
                    photoStartIndex: 0
                )

                RoundedRectangle(cornerRadius: T.rM)
                    .stroke(isSelected ? Color.ink : Color.hairline, lineWidth: 1.5)
                    .frame(width: 84, height: 48 + 12)
            }
            .padding(6)
            .contentShape(Rectangle())
            .onTapGesture {
                withAnimation(.easeInOut(duration: 0.15)) {
                    selectedLayout = layout
                }
            }

            Text(layout.displayName)
                .font(TFont.monoS)
                .foregroundColor(isSelected ? .ink : .inkSoft)
                .fontWeight(isSelected ? .semibold : .regular)
        }
    }
}

#Preview {
    EditorLayoutPickerView()
}
