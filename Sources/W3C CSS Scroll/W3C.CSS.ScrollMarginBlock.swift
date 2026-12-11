public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ScrollMarginBlock: Property, LengthConvertible, ExpressibleByIntegerLiteral,
        ExpressibleByFloatLiteral, CustomStringConvertible
    {

        case all(Length)

        case startEnd(Length, Length)

        case global(Global)

        public init(integerLiteral value: Int) {
            self = .all(.px(Double(value)))
        }

        public init(floatLiteral value: Double) {
            self = .all(.px(value))
        }
    }
}

extension W3C.CSS.ScrollMarginBlock {
    public static let property: String = "scroll-margin-block"

    public var description: String {
        switch self {
        case .all(let value):
            return value.description

        case .startEnd(let start, let end):
            return "\(start.description) \(end.description)"

        case .global(let global):
            return global.description
        }
    }

    public static func length(_ length: W3C.CSS.Length) -> Self {
        .all(length)
    }
}
