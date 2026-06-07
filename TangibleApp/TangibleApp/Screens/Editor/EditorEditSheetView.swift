import SwiftUI

struct EditorEditSheetView: View {
    var spreadIndex: Int = 7
    var onChangeLayout: () -> Void = {}
    var onAddPhoto: () -> Void = {}
    var onReplacePhoto: () -> Void = {}
    var onCrop: () -> Void = {}
    var onMove: () -> Void = {}
    var onDelete: () -> Void = {}
    var onDismiss: () -> Void = {}

    private struct ActionRow: Identifiable {
        let id = UUID()
        let icon: String
        let label: String
        let description: String?
        let isDestructive: Bool
        let action: () -> Void
    }

    var body: some View {
        TBottomSheet {
            VStack(alignment: .leading, spacing: 0) {
                // Header
                VStack(alignment: .leading, spacing: 4) {
                    Text("Spread \(spreadIndex)")
                        .font(TFont.serif(22))
                        .foregroundColor(.ink)
                    Text("3 photos · hero layout")
                        .font(TFont.caption)
                        .foregroundColor(.inkSoft)
                }
                .padding(.horizontal, T.s5)
                .padding(.top, T.s2)
                .padding(.bottom, T.s5)

                // Action rows
                let rows: [ActionRow] = [
                    ActionRow(
                        icon: "square.grid.2x2",
                        label: "Change layout",
                        description: "Currently: hero",
                        isDestructive: false,
                        action: onChangeLayout
                    ),
                    ActionRow(
                        icon: "plus.circle",
                        label: "Add photo",
                        description: nil,
                        isDestructive: false,
                        action: onAddPhoto
                    ),
                    ActionRow(
                        icon: "arrow.triangle.2.circlepath",
                        label: "Replace photo",
                        description: nil,
                        isDestructive: false,
                        action: onReplacePhoto
                    ),
                    ActionRow(
                        icon: "crop",
                        label: "Crop a photo",
                        description: nil,
                        isDestructive: false,
                        action: onCrop
                    ),
                    ActionRow(
                        icon: "arrow.right.and.line.vertical.and.arrow.left",
                        label: "Move to another spread",
                        description: nil,
                        isDestructive: false,
                        action: onMove
                    ),
                    ActionRow(
                        icon: "trash",
                        label: "Delete spread",
                        description: nil,
                        isDestructive: true,
                        action: onDelete
                    ),
                ]

                VStack(spacing: 0) {
                    ForEach(rows) { row in
                        Rectangle()
                            .fill(Color.hairline)
                            .frame(height: 1)
                            .padding(.horizontal, T.s5)

                        actionRow(row)
                    }
                }

                Color.clear.frame(height: 34)
            }
        }
    }

    private func actionRow(_ row: ActionRow) -> some View {
        Button(action: row.action) {
            HStack(spacing: T.s3) {
                Image(systemName: row.icon)
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(row.isDestructive ? .ochre : .ink)
                    .frame(width: 24)

                VStack(alignment: .leading, spacing: 2) {
                    Text(row.label)
                        .font(TFont.sans(17, weight: .regular))
                        .foregroundColor(row.isDestructive ? .ochre : .ink)

                    if let desc = row.description {
                        Text(desc)
                            .font(TFont.caption)
                            .foregroundColor(.inkSoft)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.inkSoft)
            }
            .frame(height: 56)
            .padding(.horizontal, T.s5)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ZStack(alignment: .bottom) {
        Color.inkSoft.opacity(0.3).ignoresSafeArea()
        EditorEditSheetView()
    }
}
