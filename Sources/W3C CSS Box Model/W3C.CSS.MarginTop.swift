public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum MarginTop: Property, LengthPercentageConvertible, ExpressibleByIntegerLiteral,
        ExpressibleByFloatLiteral
    {

        case lengthPercentage(LengthPercentage)

        case auto

        case global(Global)

        public init(floatLiteral value: Double) {
            self = .px(value)
        }

        public init(integerLiteral value: Int) {
            self = .px(Double(value))
        }
    }
}

extension W3C.CSS.MarginTop {
    public static let property: String = "margin-top"

    public var description: String {
        switch self {
        case .lengthPercentage(let value):
            return value.description

        case .auto:
            return "auto"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MarginTop: W3C.CSS.LengthConvertible {}

/// A sizing or margin property accepts `anchor-size()` (CSS Anchor Positioning Level 1, section 4.1).
extension W3C.CSS.MarginTop: W3C.CSS.AnchorSizeConvertible {}
