public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum Cy: Property, LengthPercentageConvertible {

        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.Cy {
    public static let property: String = "cy"

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .global(let value):
            return value.description
        }
    }
}
