public import W3C_CSS_Shared
public import W3C_CSS_Variables

extension W3C.CSS {
    public enum Length: Sendable, ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral,
        GlobalConvertible
    {

        case length(Double, Unit)

        case keyword(Keyword)

        case calculation(W3C.CSS.Calculation)

        case global(Global)

        public init(integerLiteral value: Int) {
            self = .length(Double(value), .px)
        }

        public init(floatLiteral value: Double) {
            self = .length(value, .px)
        }
    }
}

extension W3C.CSS.Length {
}

extension W3C.CSS.Length: Hashable {

    public static func == (lhs: W3C.CSS.Length, rhs: W3C.CSS.Length) -> Bool {
        switch (lhs, rhs) {
        case (.length(let value1, let unit1), .length(let value2, let unit2)):
            return value1 == value2 && unit1 == unit2

        case (.keyword(let keyword1), .keyword(let keyword2)):
            return keyword1 == keyword2

        case (.calculation(let calc1), .calculation(let calc2)):
            return calc1 == calc2

        case (.global(let global1), .global(let global2)):
            return global1 == global2

        default:
            return false
        }
    }
}

extension W3C.CSS.Length: Numeric {

    public typealias Magnitude = Double

    public var magnitude: Double {
        switch self {
        case .length(let value, _):
            return abs(value)

        case .calculation, .keyword, .global:
            return 0
        }
    }

    public init?<T>(exactly source: T) where T: BinaryInteger {
        self = .length(Double(source), .px)
    }

    @_disfavoredOverload
    public static func * (lhs: W3C.CSS.Length, rhs: W3C.CSS.Length) -> W3C.CSS.Length {
        switch (lhs, rhs) {
        case (.length(let v1, let u1), .length(let v2, let u2)) where u1 == u2:
            return .length(v1 * v2, u1)

        default:
            return .calculation(.product(.length(lhs), .length(rhs)))
        }
    }

    @_disfavoredOverload
    public static func *= (lhs: inout W3C.CSS.Length, rhs: W3C.CSS.Length) {
        lhs = lhs * rhs
    }

    @_disfavoredOverload
    public static func + (lhs: W3C.CSS.Length, rhs: W3C.CSS.Length) -> W3C.CSS.Length {
        switch (lhs, rhs) {
        case (.length(let v1, let u1), .length(let v2, let u2)) where u1 == u2:
            return .length(v1 + v2, u1)

        default:
            return .calculation(.sum(.length(lhs), .length(rhs)))
        }
    }

    @_disfavoredOverload
    public static func += (lhs: inout W3C.CSS.Length, rhs: W3C.CSS.Length) {
        lhs = lhs + rhs
    }

    @_disfavoredOverload
    public static func - (lhs: W3C.CSS.Length, rhs: W3C.CSS.Length) -> W3C.CSS.Length {
        switch (lhs, rhs) {
        case (.length(let v1, let u1), .length(let v2, let u2)) where u1 == u2:
            return .length(v1 - v2, u1)

        default:
            return .calculation(.difference(.length(lhs), .length(rhs)))
        }
    }

    @_disfavoredOverload
    public static func -= (lhs: inout W3C.CSS.Length, rhs: W3C.CSS.Length) {
        lhs = lhs - rhs
    }

    @_disfavoredOverload
    public static func / (lhs: W3C.CSS.Length, rhs: Double) -> W3C.CSS.Length {

        switch lhs {
        case .length(let value, let unit):
            return .length(value / rhs, unit)

        case .calculation(let calculation):
            return .calculation(.quotient(calculation, .number(W3C.CSS.Number(rhs))))

        case .keyword, .global:
            return lhs
        }
    }
}

extension W3C.CSS.Length {

    @_disfavoredOverload
    public static func / (lhs: W3C.CSS.Length, rhs: some BinaryInteger) -> W3C.CSS.Length {
        return lhs / Double(rhs)
    }
}

extension W3C.CSS.Length {

    public static func px(_ value: Double) -> Self { .length(value, .px) }

    public static func em(_ value: Double) -> Self { .length(value, .em) }

    public static func rem(_ value: Double) -> Self { .length(value, .rem) }

    public static func vw(_ value: Double) -> Self { .length(value, .vw) }

    public static func vh(_ value: Double) -> Self { .length(value, .vh) }

    public static let auto: Self = .keyword(.auto)

    public static let maxContent: Self = .keyword(.maxContent)

    public static let minContent: Self = .keyword(.minContent)

    public static let fitContent: Self = .keyword(.fitContent)
}

extension W3C.CSS.Length: CustomStringConvertible {

    public var description: String {
        switch self {
        case .length(let value, let unit):
            return "\(value.formatted(Formatter.Number()))\(unit.rawValue)"

        case .keyword(let keyword):
            return keyword.rawValue

        case .calculation(let calculation):
            return calculation.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Length: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.Length {
        length
    }
}

extension W3C.CSS.Length: W3C.CSS.CalculationConvertible, W3C.CSS.SubstitutionConvertible {
    /// A custom property in place of a length is a leaf of a calculation, so it can be a term of one.
    public static func substitution(_ substitution: W3C.CSS.Substitution) -> W3C.CSS.Length {
        .calculation(.substitution(substitution))
    }

    /// The length a custom property holds: `var(--name)`.
    public static func variable(_ variable: W3C.CSS.Variable<W3C.CSS.Length>) -> W3C.CSS.Length {
        .substitution(variable.reference)
    }

    /// The length a custom property holds, or `fallback` where it is not set.
    public static func variable(_ variable: W3C.CSS.Variable<W3C.CSS.Length>, fallback: W3C.CSS.Length) -> W3C.CSS.Length {
        .substitution(variable.reference(fallback: fallback))
    }
}

extension Int {

    public var px: W3C.CSS.Length { .px(Double(self)) }

    public var em: W3C.CSS.Length { .em(Double(self)) }

    public var rem: W3C.CSS.Length { .rem(Double(self)) }

    public var vw: W3C.CSS.Length { .vw(Double(self)) }

    public var vh: W3C.CSS.Length { .vh(Double(self)) }

    public var cm: W3C.CSS.Length { .length(Double(self), .cm) }

    public var mm: W3C.CSS.Length { .length(Double(self), .mm) }

    public var `in`: W3C.CSS.Length { .length(Double(self), .in) }

    public var pt: W3C.CSS.Length { .length(Double(self), .pt) }

    public var pc: W3C.CSS.Length { .length(Double(self), .pc) }

    public var ex: W3C.CSS.Length { .length(Double(self), .ex) }

    public var ch: W3C.CSS.Length { .length(Double(self), .ch) }

    public var lh: W3C.CSS.Length { .length(Double(self), .lh) }

    public var vmin: W3C.CSS.Length { .length(Double(self), .vmin) }

    public var vmax: W3C.CSS.Length { .length(Double(self), .vmax) }
}

extension Double {

    public var px: W3C.CSS.Length { .px(self) }

    public var em: W3C.CSS.Length { .em(self) }

    public var rem: W3C.CSS.Length { .rem(self) }

    public var vw: W3C.CSS.Length { .vw(self) }

    public var vh: W3C.CSS.Length { .vh(self) }

    public var cm: W3C.CSS.Length { .length(self, .cm) }

    public var mm: W3C.CSS.Length { .length(self, .mm) }

    public var `in`: W3C.CSS.Length { .length(self, .in) }

    public var pt: W3C.CSS.Length { .length(self, .pt) }

    public var pc: W3C.CSS.Length { .length(self, .pc) }

    public var ex: W3C.CSS.Length { .length(self, .ex) }

    public var ch: W3C.CSS.Length { .length(self, .ch) }

    public var lh: W3C.CSS.Length { .length(self, .lh) }

    public var vmin: W3C.CSS.Length { .length(self, .vmin) }

    public var vmax: W3C.CSS.Length { .length(self, .vmax) }
}

extension Int {

    public var q: W3C.CSS.Length { .length(Double(self), .q) }

    public var cap: W3C.CSS.Length { .length(Double(self), .cap) }

    public var ic: W3C.CSS.Length { .length(Double(self), .ic) }

    public var rlh: W3C.CSS.Length { .length(Double(self), .rlh) }
}

extension Double {

    public var q: W3C.CSS.Length { .length(self, .q) }

    public var cap: W3C.CSS.Length { .length(self, .cap) }

    public var ic: W3C.CSS.Length { .length(self, .ic) }

    public var rlh: W3C.CSS.Length { .length(self, .rlh) }
}

extension W3C.CSS.Length {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> W3C.CSS.Length {
        .calculation(calculation)
    }
}
