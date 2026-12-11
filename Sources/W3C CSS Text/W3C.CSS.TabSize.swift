public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TabSize: Property, LengthConvertible {

        case number(Int)

        case length(Length)

        case global(Global)
    }
}

extension W3C.CSS.TabSize {
    public static let property: String = "tab-size"
}

extension W3C.CSS.TabSize: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self = .number(value)
    }
}

extension W3C.CSS.TabSize: CustomStringConvertible {
    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .length(let length):
            return length.description

        case .global(let global):
            return global.description
        }
    }
}
