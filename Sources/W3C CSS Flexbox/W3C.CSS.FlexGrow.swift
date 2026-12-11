public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FlexGrow: Property, ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

        case number(Number)

        case global(Global)

        public init(integerLiteral value: Int) {
            self = .number(.init(value))
        }

        public init(floatLiteral value: Double) {
            self = .number(.init(value))
        }
    }
}

extension W3C.CSS.FlexGrow {
    public static let property: String = "flex-grow"

    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .global(let value):
            return value.description
        }
    }
}
