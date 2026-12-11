public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum PrintColorAdjust: Property {

        case economy

        case exact

        case global(Global)
    }
}

extension W3C.CSS.PrintColorAdjust {
    public static let property: String = "print-color-adjust"

    public var description: String {
        switch self {
        case .economy:
            return "economy"

        case .exact:
            return "exact"

        case .global(let global):
            return global.description
        }
    }
}
