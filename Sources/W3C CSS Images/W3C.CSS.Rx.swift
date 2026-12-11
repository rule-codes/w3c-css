public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Rx: Property, LengthPercentageConvertible {

        case lengthPercentage(LengthPercentage)

        case auto

        case global(Global)
    }
}

extension W3C.CSS.Rx {
    public static let property: String = "rx"

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .auto:
            return "auto"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Rx: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.Rx {
        .lengthPercentage(.length(length))
    }
}
extension W3C.CSS.Rx: W3C.CSS.PercentageConvertible {
    public static func percentage(_ percentage: W3C.CSS.Percentage) -> W3C.CSS.Rx {
        .lengthPercentage(.percentage(percentage))
    }
}
