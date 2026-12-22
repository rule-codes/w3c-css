public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum StrokeDasharray: Property {

        case none

        case numbers([Double])

        case lengths([Length])

        case percentages([Percentage])

        case lengthPercentages([LengthPercentage])

        case global(Global)

        public init(_ values: [Double]) {
            self = .numbers(values)
        }

        public init(_ values: [Length]) {
            self = .lengths(values)
        }

        public init(_ values: [Percentage]) {
            self = .percentages(values)
        }

        public init(_ values: [LengthPercentage]) {
            self = .lengthPercentages(values)
        }
    }
}

extension W3C.CSS.StrokeDasharray {
    public static let property: String = "stroke-dasharray"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .numbers(let values):
            return W3C.CSS.Serialization.joined(values, separator: ", ") { value in value.formatted(Formatter.Number()) }

        case .lengths(let values):
            return W3C.CSS.Serialization.joined(values, separator: ", ")

        case .percentages(let values):
            return W3C.CSS.Serialization.joined(values, separator: ", ")

        case .lengthPercentages(let values):
            return W3C.CSS.Serialization.joined(values, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}
