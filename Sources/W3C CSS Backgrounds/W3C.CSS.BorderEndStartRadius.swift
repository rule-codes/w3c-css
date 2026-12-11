public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderEndStartRadius: Property {

        case radius(LengthPercentage)

        case horizontalVertical(LengthPercentage, LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.BorderEndStartRadius {
    public static let property: String = "border-end-start-radius"
}

extension W3C.CSS.BorderEndStartRadius: CustomStringConvertible {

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

extension W3C.CSS.BorderEndStartRadius: W3C.CSS.LengthPercentageConvertible {
    public static func lengthPercentage(
        _ value: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.BorderEndStartRadius {
        .radius(value)
    }
}
