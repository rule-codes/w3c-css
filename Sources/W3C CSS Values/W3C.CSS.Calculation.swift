import Formatter
public import W3C_CSS
public import W3C_CSS_Variables

extension W3C.CSS {
    /// A calculation: the tree a math function holds (CSS Values and Units Level 4, section 10).
    ///
    /// It is the one model of a math function in this package: every numeric type holds one where
    /// it is not a literal, and a custom property inside a calculation is a leaf of this tree.
    public indirect enum Calculation: Sendable, Hashable {
        case length(Double, Length.Unit)
        case percentage(Percentage)
        case number(Number)
        case angle(Angle)
        case time(Time)
        case frequency(Frequency)
        case resolution(Resolution)
        case flex(Flex)
        case environment(Environment, fallback: Calculation?)
        /// The edge of an anchor element: `anchor()`.
        case anchor(Anchor)
        /// One dimension of an anchor element: `anchor-size()`.
        case anchorSize(Anchor.Size)
        /// A custom property: `var(--name)` or `var(--name, fallback)`.
        case substitution(W3C.CSS.Substitution)
        case sum(Calculation, Calculation)
        case difference(Calculation, Calculation)
        case product(Calculation, Calculation)
        case quotient(Calculation, Calculation)
        case minimum([Calculation])
        case maximum([Calculation])
        case clamp(minimum: Calculation, preferred: Calculation, maximum: Calculation)
    }
}

extension W3C.CSS.Calculation: W3C.CSS.PercentageConvertible, W3C.CSS.NumberConvertible, W3C.CSS.AngleConvertible {
    /// A calculation as a node of another one.
    public static func calc(_ calculation: Self) -> Self {
        calculation
    }
}

extension W3C.CSS.Calculation: W3C.CSS.LengthConvertible {
    /// A length as a node; a keyword or a CSS-wide keyword has no place in a calculation and counts as zero.
    public static func length(_ length: W3C.CSS.Length) -> Self {
        Self(length) ?? .number(0)
    }
}

extension W3C.CSS.Calculation {
    /// A length or an earlier calculation as a node of this tree; nil for a keyword.
    public init?(_ length: W3C.CSS.Length) {
        switch length {
        case .length(let value, let unit): self = .length(value, unit)
        case .calculation(let calculation): self = calculation
        case .keyword, .global: return nil
        }
    }

    public init?(_ value: W3C.CSS.LengthPercentage) {
        switch value {
        case .length(let length): self.init(length)
        case .percentage(let percentage): self = .percentage(percentage)
        case .calculation(let calculation): self = calculation
        }
    }

    public static func environment(_ variable: W3C.CSS.Environment) -> Self { .environment(variable, fallback: nil) }

    /// A typed custom property as a node.
    public static func variable<Value>(_ variable: W3C.CSS.Variable<Value>) -> Self {
        .substitution(variable.reference)
    }

    /// A typed custom property with the value to use where it is not set.
    public static func variable<Value>(_ variable: W3C.CSS.Variable<Value>, fallback: Self) -> Self {
        .substitution(.init(variable.name, fallback: fallback.argument))
    }
}

extension W3C.CSS.Calculation {
    /// The text of this node as an argument: an operation is written bare, with no `calc()` around it.
    public var argument: String {
        switch self {
        case .length(let value, let unit): "\(value.formatted(Formatter.Number()))\(unit.rawValue)"
        case .percentage(let value): value.inner?.argument ?? value.description
        case .number(let value): value.inner?.argument ?? value.description
        case .angle(let value): value.description
        case .time(let value): value.inner?.argument ?? value.description
        case .frequency(let value): value.description
        case .resolution(let value): value.description
        case .flex(let value): value.description

        case .environment(let environment, let fallback):
            fallback.map { "env(\(environment.rawValue), \($0.argument))" } ?? "env(\(environment.rawValue))"

        case .anchor(let anchor): anchor.description
        case .anchorSize(let size): size.description
        case .substitution(let substitution): substitution.description
        case .sum(let left, let right): "\(left.argument) + \(right.argument)"
        case .difference(let left, let right): "\(left.argument) - \(right.term)"
        case .product(let left, let right): "\(left.term) * \(right.term)"
        case .quotient(let left, let right): "\(left.term) / \(right.term)"
        case .minimum(let values): "min(\(W3C.CSS.Serialization.joined(values, separator: ", ", \.argument)))"
        case .maximum(let values): "max(\(W3C.CSS.Serialization.joined(values, separator: ", ", \.argument)))"

        case .clamp(let minimum, let preferred, let maximum):
            "clamp(\(minimum.argument), \(preferred.argument), \(maximum.argument))"
        }
    }

    /// Whether this node is an operation, which is written inside `calc()` where it stands alone.
    var isOperation: Bool {
        switch self {
        case .sum, .difference, .product, .quotient: true
        case .percentage(let value): value.inner?.isOperation ?? false
        case .number(let value): value.inner?.isOperation ?? false
        case .time(let value): value.inner?.isOperation ?? false
        default: false
        }
    }

    /// The text of this node as an operand that binds tighter than a sum.
    var term: String {
        switch self {
        case .sum, .difference: "(\(argument))"
        default: argument
        }
    }
}

extension W3C.CSS.Calculation: CustomStringConvertible {
    public var description: String {
        isOperation ? "calc(\(argument))" : argument
    }
}

extension W3C.CSS.Number {
    /// The math function inside this number, where it is not a literal.
    var inner: W3C.CSS.Calculation? {
        if case .calculation(let calculation) = self { calculation } else { nil }
    }
}

extension W3C.CSS.Percentage {
    /// The math function inside this percentage, where it is not a literal.
    var inner: W3C.CSS.Calculation? {
        if case .calculation(let calculation) = self { calculation } else { nil }
    }
}

extension W3C.CSS.Time {
    /// The math function inside this time, where it is not a literal.
    var inner: W3C.CSS.Calculation? {
        if case .calculation(let calculation) = self { calculation } else { nil }
    }
}
