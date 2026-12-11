public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FloodOpacity: Property, PercentageConvertible {

        case number(Number)

        case percentage(Percentage)

        case global(Global)

        public init(_ percentage: Percentage) {
            self = .percentage(percentage)
        }

        public init(_ opacity: Double) {
            self =
                if opacity >= 0 && opacity <= 1 {
                    .number(.init(opacity))
                } else {

                    .percentage(.init(opacity))
                }
        }
    }
}

extension W3C.CSS.FloodOpacity {
    public static let property: String = "flood-opacity"

    public var description: String {
        switch self {
        case .number(let number):
            guard case .literal(let value) = number else { return number.description }
            return Swift.max(0, Swift.min(1, value)).formatted(Formatter.Number())

        case .percentage(let percentage):
            return percentage.description

        case .global(let value):
            return value.description
        }
    }
}
