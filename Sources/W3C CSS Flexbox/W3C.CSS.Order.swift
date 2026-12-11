public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Order: Property {

        case value(Int)

        case global(Global)
    }
}

extension W3C.CSS.Order {
    public static let property: String = "order"
}

extension W3C.CSS.Order: CustomStringConvertible {

    public var description: String {
        switch self {
        case .value(let value):
            return "\(value)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Order {

    public static let defaultValue: W3C.CSS.Order = .value(0)
}

extension W3C.CSS.Order: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .value(value)
    }
}
