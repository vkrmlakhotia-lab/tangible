import Foundation

enum BookStatus {
    case new, draft, ordered, onHold
    var label: String {
        switch self {
        case .new:     return "NEW"
        case .draft:   return "DRAFT"
        case .ordered: return "ORDERED"
        case .onHold:  return "ON HOLD"
        }
    }
}

enum SpreadLayout: String, CaseIterable {
    case full, twin, triptych, quad, hero, grid6

    var displayName: String {
        switch self {
        case .full:     return "1-up"
        case .twin:     return "2-up"
        case .triptych: return "3-up"
        case .quad:     return "4-up"
        case .hero:     return "Hero"
        case .grid6:    return "6-up"
        }
    }

    var photoCount: Int {
        switch self {
        case .full:     return 1
        case .twin:     return 2
        case .triptych: return 3
        case .quad:     return 4
        case .hero:     return 3
        case .grid6:    return 6
        }
    }
}

struct BookSpread: Identifiable {
    let id: Int
    var layout: SpreadLayout
    var photoIds: [Int]
    var isEmpty: Bool { photoIds.isEmpty }
}

struct Book: Identifiable {
    let id: UUID
    var title: String
    var subtitle: String?
    var year: Int
    var status: BookStatus
    var spreads: [BookSpread]
    var coverPhotoId: Int
    var photoSetKey: String   // "italy", "kid", "wedding" — drives placeholder colours
    var expiryDays: Int?
    var orderedDate: Date?
    var meta: String { "\(spreads.count) spreads" }
    var isWarn: Bool { (expiryDays ?? 999) <= 3 }
}
