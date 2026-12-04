public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum R: Property, LengthPercentageConvertible {

        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.R {
    public static let property: String = "r"

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .global(let global):
            return global.description
        }
    }
}
