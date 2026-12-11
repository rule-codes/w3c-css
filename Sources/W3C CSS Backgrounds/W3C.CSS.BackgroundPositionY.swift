public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BackgroundPositionY: Property {

        case keyword(Keyword)

        case lengthPercentage(LengthPercentage)

        case offset(Keyword, LengthPercentage)

        case multiple([BackgroundPositionY])

        case global(Global)
    }
}

extension W3C.CSS.BackgroundPositionY {
    public static let property: String = "background-position-y"
}

extension W3C.CSS.BackgroundPositionY {
}

extension W3C.CSS.BackgroundPositionY: CustomStringConvertible {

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

extension W3C.CSS.BackgroundPositionY {

    public static let `default` = W3C.CSS.BackgroundPositionY.lengthPercentage(.percentage(0))

    public static let top = W3C.CSS.BackgroundPositionY.keyword(.top)

    public static let center = W3C.CSS.BackgroundPositionY.keyword(.center)

    public static let bottom = W3C.CSS.BackgroundPositionY.keyword(.bottom)

    public static func values(_ positions: [W3C.CSS.BackgroundPositionY]) -> W3C.CSS.BackgroundPositionY {
        if positions.count == 1, case let position = positions[0] {
            return position
        }
        return .multiple(positions)
    }

    public static func values(_ positions: W3C.CSS.BackgroundPositionY...) -> W3C.CSS.BackgroundPositionY {
        values(positions)
    }
}

extension W3C.CSS.BackgroundPositionY: W3C.CSS.LengthPercentageConvertible {}
