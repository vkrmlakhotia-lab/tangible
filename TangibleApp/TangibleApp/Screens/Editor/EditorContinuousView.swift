import SwiftUI

struct EditorContinuousView: View {
    var onBack: () -> Void = {}
    var onSave: () -> Void = {}

    @State private var showEditSheet = false
    @State private var selectedSpreadIndex = 0
    @State private var showCrop = false
    @State private var showCover = false

    private let layouts: [SpreadLayout] = [.full, .twin, .quad, .hero, .triptych]

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.paper.ignoresSafeArea()

            // Scroll content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // Spacer for chrome
                    Color.clear.frame(height: 103)

                    VStack(spacing: T.s5) {
                        ForEach(0..<5, id: \.self) { i in
                            HStack(alignment: .center, spacing: 0) {
                                // Spread number, offset to the left
                                Text("\(i + 1)")
                                    .font(TFont.monoS)
                                    .foregroundColor(.inkSoft)
                                    .frame(width: 28, alignment: .trailing)
                                    .padding(.trailing, T.s2)

                                TSpread(
                                    layout: layouts[i],
                                    width: 280,
                                    photoSet: "italy",
                                    photoStartIndex: i * 2
                                )
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.leading, T.s5)
                            .onTapGesture {
                                selectedSpreadIndex = i
                                showEditSheet = true
                            }
                        }
                    }
                    .padding(.bottom, 100)
                }
            }

            // Top chrome
            topChrome

            // Bottom CTA
            bottomCTA
        }
        .ignoresSafeArea(edges: .bottom)
        .sheet(isPresented: $showEditSheet) {
            EditorEditSheetView(
                spreadIndex: selectedSpreadIndex + 1,
                onCrop: {
                    showEditSheet = false
                    showCrop = true
                }
            )
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.hidden)
        }
        .fullScreenCover(isPresented: $showCrop) {
            EditorCropView(onDone: { showCrop = false }, onCancel: { showCrop = false })
        }
    }

    // MARK: - Top Chrome

    private var topChrome: some View {
        VStack(spacing: 0) {
            HStack(spacing: 0) {
                // Back
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.ink)
                        .frame(width: 44, height: 56)
                }

                Spacer()

                // Center title
                VStack(spacing: 2) {
                    Text("Italy")
                        .font(TFont.serif(17))
                        .foregroundColor(.ink)
                    Text("SPREAD \(selectedSpreadIndex + 1) / 41")
                        .font(TFont.monoS)
                        .foregroundColor(.inkSoft)
                        .tracking(0.8)
                }

                Spacer()

                // Undo / redo
                HStack(spacing: T.s2) {
                    Button(action: {}) {
                        Image(systemName: "arrow.uturn.backward")
                            .font(.system(size: 17, weight: .medium))
                            .foregroundColor(.ink)
                    }
                    Button(action: {}) {
                        Image(systemName: "arrow.uturn.forward")
                            .font(.system(size: 17, weight: .medium))
                            .foregroundColor(.inkGhost)
                    }
                }
                .padding(.trailing, T.s4)
            }
            .frame(height: 56)
            .background(Color.paper)
            .overlay(
                Rectangle()
                    .fill(Color.hairline)
                    .frame(height: 1),
                alignment: .bottom
            )
            .padding(.top, 47)
        }
        .frame(maxHeight: .infinity, alignment: .top)
    }

    // MARK: - Bottom CTA

    private var bottomCTA: some View {
        ZStack(alignment: .bottom) {
            LinearGradient(
                colors: [Color.paper.opacity(0), Color.paper],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 100)
            .allowsHitTesting(false)

            TButton(
                label: "Save & continue",
                variant: .primary,
                full: true,
                trailing: AnyView(
                    Image(systemName: "arrow.right")
                        .font(.system(size: 15, weight: .medium))
                )
            ) {
                onSave()
            }
            .padding(.horizontal, T.s5)
            .padding(.bottom, 34)
        }
    }
}

#Preview {
    EditorContinuousView()
}
