public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ZIndex: Property {

        case auto

        case integer(Int)

        case global(Global)
    }
}

extension W3C.CSS.ZIndex {
    public static let property: String = "z-index"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .integer(let value):
            return "\(value)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.ZIndex: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .integer(value)
    }
}
