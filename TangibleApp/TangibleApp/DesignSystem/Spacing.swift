import CoreGraphics

enum T {
    // 4pt spacing grid
    static let s1: CGFloat  = 4
    static let s2: CGFloat  = 8
    static let s3: CGFloat  = 12
    static let s4: CGFloat  = 16
    static let s5: CGFloat  = 24
    static let s6: CGFloat  = 32
    static let s8: CGFloat  = 48
    static let s10: CGFloat = 80

    // Corner radii
    static let rXS: CGFloat   = 4
    static let rS: CGFloat    = 6
    static let rM: CGFloat    = 12
    static let rL: CGFloat    = 20
    static let rXL: CGFloat   = 28
    static let rPill: CGFloat = 999

    // Screen dimensions (iPhone 15 base)
    static let screenW: CGFloat = 393
    static let screenH: CGFloat = 852

    // Elevation shadows
    static let elev1Shadow = (color: 0.04, y: 1.0, blur: 2.0)
    static let elev2Shadow = (color: 0.08, y: 4.0, blur: 24.0)
}
