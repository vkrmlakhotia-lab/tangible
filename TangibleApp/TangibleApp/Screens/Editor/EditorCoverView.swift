import SwiftUI

struct EditorCoverView: View {
    var onSave: () -> Void = {}
    var onDismiss: () -> Void = {}

    @State private var titleText = "Italy"
    @State private var yearText = "2026"
    @State private var subtitleText = "Ten days in Tuscany"

    private let maxSubtitleLength = 40

    var body: some View {
        ZStack(alignment: .bottom) {
            // Full-screen blurred background photo
            coverBackground

            // Ink backdrop for bottom sheet
            Color.ink.opacity(0.32)
                .ignoresSafeArea()

            // Bottom sheet
            TBottomSheet {
                sheetContent
            }
        }
        .ignoresSafeArea(edges: .bottom)
    }

    // MARK: - Cover Background

    private var coverBackground: some View {
        ZStack(alignment: .bottom) {
            TPhotoFill(set: "italy", index: 0)
                .blur(radius: 6)
                .opacity(0.55)
                .ignoresSafeArea()

            // Cover preview
            ZStack(alignment: .bottom) {
                TPhotoPlaceholder(set: "italy", index: 0, width: 280, height: 180, radius: T.rM)
                    .overlay(
                        LinearGradient(
                            colors: [Color.black.opacity(0), Color.black.opacity(0.65)],
                            startPoint: .center,
                            endPoint: .bottom
                        )
                        .clipShape(RoundedRectangle(cornerRadius: T.rM))
                    )

                VStack(alignment: .leading, spacing: 4) {
                    Text("Italy")
                        .font(TFont.serif(28))
                        .foregroundColor(.paper)
                    Text("Ten days in Tuscany")
                        .font(TFont.sans(13, weight: .regular))
                        .foregroundColor(Color.paper.opacity(0.92))
                    Text("2026")
                        .font(TFont.mono(11, weight: .medium))
                        .foregroundColor(Color.paper.opacity(0.92))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, T.s4)
                .padding(.bottom, T.s4)
            }
            .frame(width: 280, height: 180)
            .padding(.bottom, 320)
        }
    }

    // MARK: - Sheet Content

    private var sheetContent: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Header
            Text("Edit cover")
                .font(TFont.serif(22))
                .foregroundColor(.ink)
                .padding(.horizontal, T.s5)
                .padding(.top, T.s2)
                .padding(.bottom, T.s4)

            // Title + Year row
            HStack(spacing: T.s2) {
                // Title (2/3 width)
                editField(label: "TITLE", text: $titleText, font: TFont.serif(18))
                    .frame(maxWidth: .infinity)

                // Year (1/3 width)
                editField(label: "YEAR", text: $yearText, font: TFont.sans(17, weight: .regular))
                    .frame(maxWidth: .infinity / 2)
            }
            .padding(.horizontal, T.s5)
            .padding(.bottom, T.s3)

            // Subtitle field
            VStack(alignment: .leading, spacing: 4) {
                editField(label: "SUBTITLE", text: $subtitleText, font: TFont.sans(17, weight: .regular))
                    .padding(.horizontal, T.s5)

                Text("\(subtitleText.count) / \(maxSubtitleLength)")
                    .font(TFont.caption)
                    .foregroundColor(.inkSoft)
                    .padding(.horizontal, T.s5)
            }
            .padding(.bottom, T.s4)

            // Hero photo section
            heroPhotoSection
                .padding(.bottom, T.s4)

            // Save button
            TButton(label: "Save cover", variant: .primary, full: true, action: onSave)
                .padding(.horizontal, T.s5)
                .padding(.bottom, 34)
        }
    }

    // MARK: - Edit Field

    private func editField(label: String, text: Binding<String>, font: Font) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(TFont.monoS)
                .foregroundColor(.inkSoft)
                .tracking(0.8)

            HStack {
                Text(text.wrappedValue)
                    .font(font)
                    .foregroundColor(.ink)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Image(systemName: "pencil")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.inkSoft)
            }
            .frame(height: 48)
            .padding(.horizontal, T.s3)
            .overlay(
                RoundedRectangle(cornerRadius: T.rM)
                    .stroke(Color.ink, lineWidth: 1.5)
            )
        }
    }

    // MARK: - Hero Photo Section

    private var heroPhotoSection: some View {
        VStack(alignment: .leading, spacing: T.s2) {
            Text("HERO PHOTO")
                .font(TFont.monoS)
                .foregroundColor(.inkSoft)
                .tracking(0.8)
                .padding(.horizontal, T.s5)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: T.s2) {
                    // First photo with ochre selection ring
                    TPhotoPlaceholder(set: "italy", index: 0, width: 64, height: 64, radius: T.rS)
                        .overlay(
                            RoundedRectangle(cornerRadius: T.rS)
                                .stroke(Color.ochre, lineWidth: 2)
                        )

                    // More photo thumbnails
                    ForEach(1..<5, id: \.self) { i in
                        TPhotoPlaceholder(set: "italy", index: i, width: 64, height: 64, radius: T.rS)
                    }

                    // Browse more tile
                    ZStack {
                        RoundedRectangle(cornerRadius: T.rS)
                            .stroke(Color.inkGhost, style: StrokeStyle(lineWidth: 1.5, dash: [4, 3]))
                            .frame(width: 64, height: 64)
                        Image(systemName: "chevron.right")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.inkGhost)
                    }
                }
                .padding(.horizontal, T.s5)
            }

            Text("Tap a photo, or browse the full library →")
                .font(TFont.caption)
                .foregroundColor(.inkSoft)
                .padding(.horizontal, T.s5)
        }
    }
}

#Preview {
    EditorCoverView()
}
