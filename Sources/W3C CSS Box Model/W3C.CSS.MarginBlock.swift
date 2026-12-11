public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MarginBlock: Property, LengthPercentageConvertible {

        case uniform(LengthPercentage)

        case separate(start: LengthPercentage, end: LengthPercentage)

        case global(Global)

        public init(_ start: LengthPercentage, _ end: LengthPercentage) {
            self = .separate(start: start, end: end)
        }

        public init(_ value: LengthPercentage) {
            self = .uniform(value)
        }

        public init(_ start: Length, _ end: Length) {
            self = .separate(start: .length(start), end: .length(end))
        }

        public init(_ value: Length) {
            self = .uniform(.length(value))
        }
    }
}

extension W3C.CSS.MarginBlock {
    public static let property: String = "margin-block"

    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.MarginBlock {
        .uniform(value)
    }
}

extension W3C.CSS.MarginBlock: CustomStringConvertible {
    public var description: String {
        switch self {
        case .uniform(let value):
            return value.description

        case .separate(let start, let end):
            return "\(start.description) \(end.description)"

        case .global(let global):
            return global.description
        }
    }
}
