public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum StrokeDashoffset: Property, LengthPercentageConvertible {

        case number(Number)

        case lengthPercentage(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.StrokeDashoffset {
    public static let property: String = "stroke-dashoffset"
}

extension W3C.CSS.StrokeDashoffset: CustomStringConvertible {
    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.StrokeDashoffset: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .number(.init(value))
    }

    public init(floatLiteral value: Double) {
        self = .number(.init(value))
    }
}
