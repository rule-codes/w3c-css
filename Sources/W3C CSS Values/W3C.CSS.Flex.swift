import Formatter
public import W3C_CSS_Shared

extension W3C.CSS {
    /// A `<flex>`: a number of `fr` units, or the math function that computes it (CSS Grid Level 2, section 7.2.4).
    public enum Flex: Sendable, Hashable {

        case fr(Double)

        case calculation(W3C.CSS.Calculation)

        public init(_ number: Double) {
            self = .fr(number)
        }

        public init(_ number: some BinaryInteger) {
            self = .fr(Double(number))
        }
    }
}

extension W3C.CSS.Flex: W3C.CSS.CalculationConvertible, W3C.CSS.SubstitutionConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> W3C.CSS.Flex {
        .calculation(calculation)
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> W3C.CSS.Flex {
        .calculation(.substitution(substitution))
    }
}

extension W3C.CSS.Flex: CustomStringConvertible {

    public var description: String {
        switch self {
        case .fr(let number): number.formatted(Formatter.Number()) + "fr"
        case .calculation(let calculation): calculation.description
        }
    }
}

extension W3C.CSS.Flex: ExpressibleByIntegerLiteral {

    public init(integerLiteral number: IntegerLiteralType) {
        self.init(number)
    }
}

extension W3C.CSS.Flex: ExpressibleByFloatLiteral {

    public init(floatLiteral number: FloatLiteralType) {
        self.init(number)
    }
}
