public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderBottomRightRadius: Property {

        case radius(LengthPercentage)

        case elliptical(LengthPercentage, LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.BorderBottomRightRadius {
    public static let property: String = "border-bottom-right-radius"
}

extension W3C.CSS.BorderBottomRightRadius {

    public init(_ radius: W3C.CSS.LengthPercentage) {
        self = .radius(radius)
    }

    public init(_ horizontal: W3C.CSS.LengthPercentage, _ vertical: W3C.CSS.LengthPercentage) {
        self = .elliptical(horizontal, vertical)
    }

    public init(radius: W3C.CSS.LengthPercentage) {
        self = .radius(radius)
    }

    public init(horizontalRadius: W3C.CSS.LengthPercentage, verticalRadius: W3C.CSS.LengthPercentage) {
        self = .elliptical(horizontalRadius, verticalRadius)
    }
}

extension W3C.CSS.BorderBottomRightRadius: W3C.CSS.LengthPercentageConvertible {
    public static func lengthPercentage(
        _ value: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.BorderBottomRightRadius {
        .radius(value)
    }
}

extension W3C.CSS.BorderBottomRightRadius: CustomStringConvertible {

    public var description: String {
        switch self {
        case .radius(let radius):
            return radius.description

        case .elliptical(let horizontal, let vertical):
            return "\(horizontal.description) \(vertical.description)"

        case .global(let global):
            return global.description
        }
    }
}
