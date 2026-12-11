public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontWeight: Property, ExpressibleByIntegerLiteral {

        case number(Int)

        case normal

        case bold

        case lighter

        case bolder

        case global(Global)

        public init(integerLiteral value: Int) {
            self = .number(value)
        }
    }
}

extension W3C.CSS.FontWeight {
    public static let property: String = "font-weight"

    public static let thin: W3C.CSS.FontWeight = .number(100)

    public static let extraLight: W3C.CSS.FontWeight = .number(200)

    public static let light: W3C.CSS.FontWeight = .number(300)

    public static let medium: W3C.CSS.FontWeight = .number(500)

    public static let semiBold: W3C.CSS.FontWeight = .number(600)

    public static let extraBold: W3C.CSS.FontWeight = .number(800)

    public static let black: W3C.CSS.FontWeight = .number(900)

    public static let extraBlack: W3C.CSS.FontWeight = .number(950)

    public var description: String {
        switch self {
        case .number(let number):

            let clampedValue = Swift.max(1, Swift.min(1000, number))
            return "\(clampedValue)"

        case .normal:
            return "normal"

        case .bold:
            return "bold"

        case .lighter:
            return "lighter"

        case .bolder:
            return "bolder"

        case .global(let value):
            return value.description
        }
    }
}
