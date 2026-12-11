public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ScrollPaddingBottom: Property, LengthPercentageConvertible, CustomStringConvertible {

        case auto

        case lengthPercentage(LengthPercentage)

        case global(Global)

    }
}

extension W3C.CSS.ScrollPaddingBottom {
    public static let property: String = "scroll-padding-bottom"

    public var description: String {
        switch self {
        case .auto: return "auto"
        case .lengthPercentage(let lengthPercentage): return lengthPercentage.description
        case .global(let global): return global.description
        }
    }

    public static func px(_ value: Double) -> Self {
        .length(.px(value))
    }

    public static func percent(_ value: Double) -> Self {
        .percentage(.init(value))
    }
}
