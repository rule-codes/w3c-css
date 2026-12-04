public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum MaxInlineSize: Property {

        case size(Size)

        case none

        case global(Global)
    }
}

extension W3C.CSS.MaxInlineSize {
    public static let property: String = "max-inline-size"
}

extension W3C.CSS.MaxInlineSize: CustomStringConvertible {

    public var description: String {
        switch self {
        case .size(let size):
            return size.description

        case .none:
            return "none"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MaxInlineSize: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.MaxInlineSize {
        .size(.single(length))
    }
}

extension W3C.CSS.MaxInlineSize {

    public static let maxContent: W3C.CSS.MaxInlineSize = .size(.maxContent)

    public static let minContent: W3C.CSS.MaxInlineSize = .size(.minContent)

    public static let fitContent: W3C.CSS.MaxInlineSize = .size(.fitContent)

    public static let contain: W3C.CSS.MaxInlineSize = .size(.contain)

    public static let cover: W3C.CSS.MaxInlineSize = .size(.cover)
}

extension W3C.CSS.MaxInlineSize: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .px(Double(value))
    }

    public init(floatLiteral value: Double) {
        self = .px(value)
    }
}

/// A sizing or margin property accepts `anchor-size()` (CSS Anchor Positioning Level 1, section 4.1).
extension W3C.CSS.MaxInlineSize: W3C.CSS.AnchorSizeConvertible {}
