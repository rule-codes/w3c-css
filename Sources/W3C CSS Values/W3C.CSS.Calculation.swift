import Formatter
public import W3C_CSS
public import W3C_CSS_Variables

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Calculation: Sendable, Hashable {
        case length(Double, Length.Unit)
        indirect case percentage(Percentage)
        indirect case number(Number)
        indirect case angle(Angle)
        indirect case time(Time)
        indirect case frequency(Frequency)
        indirect case resolution(Resolution)
        indirect case flex(Flex)
        indirect case environment(Environment, fallback: Calculation?)
        indirect case anchor(Anchor)
        indirect case anchorSize(Anchor.Size)
        case substitution(W3C.CSS.Substitution)
        indirect case sum(Calculation, Calculation)
        indirect case difference(Calculation, Calculation)
        indirect case product(Calculation, Calculation)
        indirect case quotient(Calculation, Calculation)
        case minimum([Calculation])
        case maximum([Calculation])
        indirect case clamp(minimum: Calculation, preferred: Calculation, maximum: Calculation)
    }
}

extension W3C.CSS.Calculation: W3C.CSS.PercentageConvertible, W3C.CSS.NumberConvertible, W3C.CSS.AngleConvertible {
    public static func calc(_ calculation: Self) -> Self {
        calculation
    }
}

extension W3C.CSS.Calculation: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> Self {
        Self(length) ?? .length(0, .px)
    }
}

extension W3C.CSS.Calculation {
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

    public static func variable<Value>(_ variable: W3C.CSS.Variable<Value>) -> Self {
        .substitution(variable.reference)
    }

    public static func variable<Value>(_ variable: W3C.CSS.Variable<Value>, fallback: Self) -> Self {
        .substitution(.init(variable.name, fallback: fallback.argument))
    }
}

extension W3C.CSS.Calculation {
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
        case .minimum(let values): "min(\(W3C.CSS.Serialization.joined(values, separator: ", ", { $0.argument })))"
        case .maximum(let values): "max(\(W3C.CSS.Serialization.joined(values, separator: ", ", { $0.argument })))"

        case .clamp(let minimum, let preferred, let maximum):
            "clamp(\(minimum.argument), \(preferred.argument), \(maximum.argument))"
        }
    }

    var isOperation: Bool {
        switch self {
        case .sum, .difference, .product, .quotient: true
        case .percentage(let value): value.inner?.isOperation ?? false
        case .number(let value): value.inner?.isOperation ?? false
        case .time(let value): value.inner?.isOperation ?? false
        default: false
        }
    }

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
    var inner: W3C.CSS.Calculation? {
        if case .calculation(let calculation) = self { calculation } else { nil }
    }
}

extension W3C.CSS.Percentage {
    var inner: W3C.CSS.Calculation? {
        if case .calculation(let calculation) = self { calculation } else { nil }
    }
}

extension W3C.CSS.Time {
    var inner: W3C.CSS.Calculation? {
        if case .calculation(let calculation) = self { calculation } else { nil }
    }
}
