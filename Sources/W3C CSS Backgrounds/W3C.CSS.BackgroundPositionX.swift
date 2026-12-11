public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BackgroundPositionX: Property, LengthPercentageConvertible {

        case keyword(Keyword)

        case lengthPercentage(LengthPercentage)

        case offset(Keyword, LengthPercentage)

        case multiple([BackgroundPositionX])

        case global(Global)

    }
}

extension W3C.CSS.BackgroundPositionX {
    public static let property: String = "background-position-x"
}

extension W3C.CSS.BackgroundPositionX {
}

extension W3C.CSS.BackgroundPositionX: CustomStringConvertible {

    public var description: String {
        switch self {
        case .keyword(let keyword):
            return keyword.rawValue

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .offset(let keyword, let value):
            return "\(keyword.rawValue) \(value)"

        case .multiple(let positions):
            return W3C.CSS.Serialization.joined(positions, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BackgroundPositionX {

    public static let `default` = W3C.CSS.BackgroundPositionX.zero

    public static let left = W3C.CSS.BackgroundPositionX.keyword(.left)

    public static let center = W3C.CSS.BackgroundPositionX.keyword(.center)

    public static let right = W3C.CSS.BackgroundPositionX.keyword(.right)
}
