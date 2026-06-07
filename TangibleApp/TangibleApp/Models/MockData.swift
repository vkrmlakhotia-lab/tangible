import Foundation

enum MockData {
    static let books: [Book] = [
        Book(
            id: UUID(),
            title: "Italy",
            subtitle: "Ten days in Tuscany",
            year: 2026,
            status: .new,
            spreads: (1...41).map { BookSpread(id: $0, layout: .twin, photoIds: [$0 * 2, $0 * 2 + 1]) },
            coverPhotoId: 0,
            photoSetKey: "italy",
            expiryDays: 30
        ),
        Book(
            id: UUID(),
            title: "Kai's first year",
            subtitle: nil,
            year: 2024,
            status: .draft,
            spreads: (1...62).map { BookSpread(id: $0, layout: .quad, photoIds: Array($0*4..<$0*4+4)) },
            coverPhotoId: 100,
            photoSetKey: "kid",
            expiryDays: 25
        ),
        Book(
            id: UUID(),
            title: "Camping weekend",
            subtitle: nil,
            year: 2025,
            status: .draft,
            spreads: (1...22).map { BookSpread(id: $0, layout: .twin, photoIds: [$0 * 2, $0 * 2 + 1]) },
            coverPhotoId: 200,
            photoSetKey: "italy",
            expiryDays: 2
        ),
        Book(
            id: UUID(),
            title: "Wedding · 2025",
            subtitle: nil,
            year: 2025,
            status: .ordered,
            spreads: (1...86).map { BookSpread(id: $0, layout: .hero, photoIds: Array($0*3..<$0*3+3)) },
            coverPhotoId: 300,
            photoSetKey: "wedding",
            expiryDays: nil,
            orderedDate: Calendar.current.date(byAdding: .day, value: -30, to: Date())
        ),
    ]

    static var italyBook: Book { books[0] }
    static var kaiBook:   Book { books[1] }
    static var campingBook: Book { books[2] }
    static var weddingBook: Book { books[3] }

    // Photo placeholder colour seeds — deterministic per photoSetKey + index
    static func photoColor(set: String, index: Int) -> (r: Double, g: Double, b: Double) {
        let seeds: [String: [(Double, Double, Double)]] = [
            "italy":   [(0.76, 0.68, 0.56), (0.72, 0.64, 0.52), (0.68, 0.60, 0.48),
                        (0.80, 0.72, 0.60), (0.64, 0.56, 0.44), (0.78, 0.70, 0.58),
                        (0.70, 0.62, 0.50), (0.74, 0.66, 0.54), (0.66, 0.58, 0.46),
                        (0.82, 0.74, 0.62), (0.62, 0.54, 0.42), (0.76, 0.68, 0.56)],
            "kid":     [(0.88, 0.82, 0.70), (0.84, 0.78, 0.66), (0.86, 0.80, 0.68),
                        (0.82, 0.76, 0.64), (0.90, 0.84, 0.72), (0.80, 0.74, 0.62)],
            "wedding": [(0.92, 0.88, 0.80), (0.90, 0.86, 0.78), (0.88, 0.84, 0.76),
                        (0.86, 0.82, 0.74), (0.94, 0.90, 0.82), (0.84, 0.80, 0.72)],
        ]
        let palette = seeds[set] ?? seeds["italy"]!
        return palette[index % palette.count]
    }
}
