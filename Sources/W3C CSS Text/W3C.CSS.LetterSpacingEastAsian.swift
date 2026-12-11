public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum LetterSpacingEastAsian: Property, LengthConvertible {

        case normal

        case length(Length)

        case global(Global)
    }
}

extension W3C.CSS.LetterSpacingEastAsian {
    public static let property: String = "letter-spacing-east-asian"
}

extension W3C.CSS.LetterSpacingEastAsian: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .length(let value):
            return value.description

        case .global(let global):
            return global.description
        }
    }
}
