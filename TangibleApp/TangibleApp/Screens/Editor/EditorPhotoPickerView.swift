import SwiftUI

struct EditorPhotoPickerView: View {
    var onAdd: ([Int]) -> Void = { _ in }
    var onDismiss: () -> Void = {}

    @State private var selectedIndices: [Int] = [1, 5]

    let screenW: CGFloat = 393

    private let filters = ["Aug", "People", "Places", "Albums"]

    var body: some View {
        ZStack {
            Color.paper.ignoresSafeArea()

            VStack(spacing: 0) {
                // Top bar — spread preview behind sheet
                topBar

                // Bottom sheet slides over
                photoSheet
            }
        }
    }

    // MARK: - Top Bar

    private var topBar: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: onDismiss) {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 13, weight: .medium))
                        Text("Editor")
                            .font(TFont.caption)
                    }
                    .foregroundColor(.ink)
                }
                Spacer()
            }
            .padding(.horizontal, T.s5)
            .padding(.top, 56)
            .padding(.bottom, T.s3)

            TSpread(
                layout: .quad,
                width: screenW - 48,
                photoSet: "italy",
                photoStartIndex: 0
            )
            .padding(.horizontal, T.s5)
            .padding(.bottom, T.s4)
        }
        .background(Color.paper)
    }

    // MARK: - Photo Sheet

    private var photoSheet: some View {
        VStack(spacing: 0) {
            // Drag handle
            Capsule()
                .fill(Color.hairline)
                .frame(width: 36, height: 4)
                .padding(.top, T.s3)
                .padding(.bottom, T.s3)

            // Search bar
            searchBar
                .padding(.horizontal, T.s5)
                .padding(.bottom, T.s3)

            // Filter chips
            filterChips
                .padding(.bottom, T.s3)

            // Section label
            Text("AUG 14 · AMALFI")
                .font(TFont.monoS)
                .foregroundColor(.inkSoft)
                .tracking(1.0)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, T.s5)
                .padding(.bottom, T.s2)

            // Photo grid
            photoGrid

            // Add button
            addButton
                .padding(.horizontal, T.s5)
                .padding(.bottom, 34)
        }
        .background(Color.paper)
        .clipShape(
            UnevenRoundedRectangle(
                topLeadingRadius: T.rXL,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: T.rXL
            )
        )
        .shadow(color: Color.ink.opacity(0.12), radius: 24, x: 0, y: -2)
        .frame(maxHeight: .infinity)
    }

    // MARK: - Search Bar

    private var searchBar: some View {
        HStack(spacing: T.s2) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(.inkSoft)
            Text("Search · Aug 2026")
                .font(TFont.body)
                .foregroundColor(.inkGhost)
            Spacer()
        }
        .frame(height: 44)
        .padding(.horizontal, T.s4)
        .overlay(
            RoundedRectangle(cornerRadius: T.rPill)
                .stroke(Color.ink, lineWidth: 1.5)
        )
    }

    // MARK: - Filter Chips

    private var filterChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: T.s2) {
                ForEach(filters, id: \.self) { filter in
                    let isSelected = filter == "Aug"
                    Text(filter)
                        .font(TFont.sans(13, weight: isSelected ? .semibold : .regular))
                        .foregroundColor(isSelected ? .paper : .ink)
                        .padding(.horizontal, T.s3)
                        .frame(height: 32)
                        .background(isSelected ? Color.ink : Color.clear)
                        .overlay(
                            Capsule()
                                .stroke(isSelected ? Color.ink : Color.hairline, lineWidth: 1.5)
                        )
                        .clipShape(Capsule())
                }
            }
            .padding(.horizontal, T.s5)
        }
    }

    // MARK: - Photo Grid

    private var photoGrid: some View {
        let cellSize = (screenW - 48 - 12) / 4

        return ScrollView(showsIndicators: false) {
            let columns = Array(repeating: GridItem(.fixed(cellSize), spacing: 4), count: 4)
            LazyVGrid(columns: columns, spacing: 4) {
                ForEach(0..<16, id: \.self) { i in
                    ZStack(alignment: .topTrailing) {
                        TPhotoPlaceholder(
                            set: "italy",
                            index: i,
                            width: cellSize,
                            height: cellSize,
                            radius: 2
                        )

                        // Badge for selected photos
                        if let selIdx = selectedIndices.firstIndex(of: i) {
                            ZStack {
                                Circle()
                                    .fill(Color.ink)
                                    .frame(width: 22, height: 22)
                                Text("\(selIdx + 1)")
                                    .font(TFont.sans(11, weight: .bold))
                                    .foregroundColor(.paper)
                            }
                            .padding(4)
                        }
                    }
                    .onTapGesture {
                        toggleSelection(i)
                    }
                }
            }
            .padding(.horizontal, T.s5)
        }
        .frame(maxHeight: 280)
    }

    // MARK: - Add Button

    private var addButton: some View {
        TButton(
            label: "Add \(selectedIndices.count) photo\(selectedIndices.count == 1 ? "" : "s")",
            variant: .primary,
            full: true
        ) {
            onAdd(selectedIndices)
            onDismiss()
        }
    }

    // MARK: - Helpers

    private func toggleSelection(_ index: Int) {
        if let existing = selectedIndices.firstIndex(of: index) {
            selectedIndices.remove(at: existing)
        } else {
            selectedIndices.append(index)
        }
    }
}

#Preview {
    EditorPhotoPickerView()
}
