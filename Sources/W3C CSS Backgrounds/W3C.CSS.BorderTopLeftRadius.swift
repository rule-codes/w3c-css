public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderTopLeftRadius: Property {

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

extension W3C.CSS.BorderTopLeftRadius {
    public static let property: String = "border-top-left-radius"
}

extension W3C.CSS.BorderTopLeftRadius: W3C.CSS.LengthPercentageConvertible {
    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.BorderTopLeftRadius {
        .radius(value)
    }
}

extension W3C.CSS.BorderTopLeftRadius: CustomStringConvertible {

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
