public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum MinBlockSize: Property {

        case size(Size)

        case global(Global)
    }
}

extension W3C.CSS.MinBlockSize {
    public static let property: String = "min-block-size"
}

extension W3C.CSS.MinBlockSize: CustomStringConvertible {

    public var description: String {
        switch self {
        case .size(let size):
            return size.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MinBlockSize: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.MinBlockSize {
        .size(.single(length))
    }
}

extension W3C.CSS.MinBlockSize {

    public static let auto: W3C.CSS.MinBlockSize = .size(.auto)

    public static let maxContent: W3C.CSS.MinBlockSize = .size(.maxContent)

    public static let minContent: W3C.CSS.MinBlockSize = .size(.minContent)

    public static let fitContent: W3C.CSS.MinBlockSize = .size(.fitContent)

    public static let contain: W3C.CSS.MinBlockSize = .size(.contain)

    public static let cover: W3C.CSS.MinBlockSize = .size(.cover)
}

extension W3C.CSS.MinBlockSize: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .px(Double(value))
    }

    public init(floatLiteral value: Double) {
        self = .px(value)
    }
}

/// A sizing or margin property accepts `anchor-size()` (CSS Anchor Positioning Level 1, section 4.1).
extension W3C.CSS.MinBlockSize: W3C.CSS.AnchorSizeConvertible {}
