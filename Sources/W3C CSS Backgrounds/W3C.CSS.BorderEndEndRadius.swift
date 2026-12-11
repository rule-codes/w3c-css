public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderEndEndRadius: Property {

        case radius(LengthPercentage)

        case horizontalVertical(LengthPercentage, LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.BorderEndEndRadius {
    public static let property: String = "border-end-end-radius"
}

extension W3C.CSS.BorderEndEndRadius: CustomStringConvertible {

    public var description: String {
        switch self {
        case .radius(let radius):
            return radius.description

        case .horizontalVertical(let horizontal, let vertical):
            return "\(horizontal) \(vertical)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderEndEndRadius: W3C.CSS.LengthPercentageConvertible {
    public static func lengthPercentage(
        _ value: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.BorderEndEndRadius {
        .radius(value)
    }
}
