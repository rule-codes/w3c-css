public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum RowGap: Property, LengthPercentageConvertible {

        case lengthPercentage(LengthPercentage)

        case normal

        case global(Global)
    }
}

extension W3C.CSS.RowGap {
    public static let property: String = "row-gap"

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .normal:
            return "normal"

        case .global(let global):
            return global.description
        }
    }
}
