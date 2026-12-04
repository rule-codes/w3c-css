public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum Opacity: Property, NumberConvertible, PercentageConvertible {

        /// A number from 0 to 1 or a percentage; a number may be a calculation.
        case value(AlphaValue)

        case global(Global)

        /// A literal opacity, held between 0 and 1.
        public init(_ value: Double) {
            self = .value(.number(Number(Swift.max(0, Swift.min(1, value)))))
        }
    }
}

extension W3C.CSS.Opacity {
    public static let property: String = "opacity"

    public static let transparent: W3C.CSS.Opacity = .init(0)

    public static let opaque: W3C.CSS.Opacity = .init(1)

    public static func number(_ number: W3C.CSS.Number) -> W3C.CSS.Opacity {
        .value(.number(number))
    }

    public static func percentage(_ percentage: W3C.CSS.Percentage) -> W3C.CSS.Opacity {
        .value(.percentage(percentage))
    }

    public static func calc(_ calculation: W3C.CSS.Calculation) -> W3C.CSS.Opacity {
        .value(.calc(calculation))
    }

    /// A literal opacity, held between 0 and 1.
    public static func value(_ value: Double) -> W3C.CSS.Opacity {
        .init(value)
    }
}

extension W3C.CSS.Opacity: CustomStringConvertible {

    public var description: String {
        switch self {
        case .value(.number(let number)):
            guard case .literal(let value) = number else { return number.description }
            let rounded = (value * 100).rounded() / 100
            guard rounded.truncatingRemainder(dividingBy: 1) == 0 else {
                return String(rounded)
            }
            return String(Int(rounded))

        case .value(.percentage(let percentage)):
            return percentage.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Opacity: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self.init(value)
    }
}

extension W3C.CSS.Opacity: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self.init(Double(value))
    }
}
