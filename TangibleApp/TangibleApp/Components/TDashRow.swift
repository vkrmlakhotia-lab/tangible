import SwiftUI

struct TDashRow: View {
    var book: Book
    var selected: Bool = false
    var onTap: () -> Void = {}

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: T.s3) {
                // Selection circle
                ZStack {
                    Circle()
                        .stroke(Color.ink, lineWidth: 2)
                        .frame(width: 22, height: 22)
                    if selected {
                        Circle()
                            .fill(Color.ink)
                            .frame(width: 22, height: 22)
                        Image(systemName: "checkmark")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.paper)
                    }
                }

                // Book cover
                TBookCover(
                    photoSet: book.photoSetKey,
                    photoIndex: 0,
                    width: 48,
                    height: 64,
                    badge: book.status.label,
                    warn: book.isWarn
                )

                // Text stack
                VStack(alignment: .leading, spacing: 2) {
                    // Status badge pill
                    Text(book.status.label)
                        .font(TFont.mono(9, weight: .semibold))
                        .tracking(1.0)
                        .foregroundColor(.inkSoft)
                        .textCase(.uppercase)

                    // Title
                    Text(book.title)
                        .font(TFont.sans(17, weight: .medium))
                        .foregroundColor(.ink)
                        .lineLimit(1)

                    // Meta (spread count)
                    Text(book.meta)
                        .font(TFont.caption)
                        .foregroundColor(.inkSoft)

                    // Expiry line
                    if let days = book.expiryDays {
                        if book.isWarn {
                            Text("! \(days) days left")
                                .font(TFont.monoS)
                                .foregroundColor(.ochre)
                        } else {
                            Text("\(days) days left")
                                .font(TFont.caption)
                                .foregroundColor(.inkSoft)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                // Chevron
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.inkSoft)
            }
            .padding(.vertical, 14)
            .padding(.horizontal, T.s4)
            .background(selected ? Color.paperWarm : Color.paper)
            .overlay(
                RoundedRectangle(cornerRadius: T.rL)
                    .stroke(selected ? Color.ink : Color.hairline, lineWidth: 1.5)
            )
            .clipShape(RoundedRectangle(cornerRadius: T.rL))
        }
        .buttonStyle(.plain)
    }
}
