public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Cx: Property, LengthPercentageConvertible {

        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.Cx {
    public static let property: String = "cx"

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .global(let value):
            return value.description
        }
    }
}
