public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum StrokeMiterlimit: Property, ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral,
        CustomStringConvertible
    {

        case value(Double)

        case global(Global)

        public init(integerLiteral value: Int) {
            self = .value(Double(value))
        }

        public init(floatLiteral value: Double) {
            self = .value(value)
        }
    }
}

extension W3C.CSS.StrokeMiterlimit {
    public static let property: String = "stroke-miterlimit"

    public var description: String {
        switch self {
        case .value(let limit):

            let clampedValue = Swift.max(1.0, limit)
            return clampedValue.formatted(Formatter.Number())

        case .global(let global):
            return global.description
        }
    }

    public static func limit(_ limit: Double) -> Self {
        .value(limit)
    }
}
