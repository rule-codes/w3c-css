public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderTopRightRadius: Property {

        case radius(LengthPercentage)

        case elliptical(LengthPercentage, LengthPercentage)

        case global(Global)

        public init(_ horizontal: LengthPercentage, _ vertical: LengthPercentage? = nil) {
            self =
                if let vertical {
                    .elliptical(horizontal, vertical)
                } else {
                    .radius(horizontal)
                }
        }

        public init(radius: LengthPercentage) {
            self = .radius(radius)
        }

        public init(horizontalRadius: LengthPercentage, verticalRadius: LengthPercentage) {
            self = .elliptical(horizontalRadius, verticalRadius)
        }
    }
}

extension W3C.CSS.BorderTopRightRadius {
    public static let property: String = "border-top-right-radius"
}

extension W3C.CSS.BorderTopRightRadius: W3C.CSS.LengthPercentageConvertible {
    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.BorderTopRightRadius {
        .radius(value)
    }
}

extension W3C.CSS.BorderTopRightRadius: W3C.CSS.PercentageConvertible {

    public static func percentage(_ percentage: W3C.CSS.Percentage) -> W3C.CSS.BorderTopRightRadius {
        .radius(.percentage(percentage))
    }
}

extension W3C.CSS.BorderTopRightRadius: CustomStringConvertible {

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
