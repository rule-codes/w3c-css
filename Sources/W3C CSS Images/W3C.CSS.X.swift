public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum X: Property, LengthPercentageConvertible {
        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.X {
    public static let property: String = "x"

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .global(let global):
            return global.description
        }
    }
}
