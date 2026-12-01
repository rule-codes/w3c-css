import Formatter
public import W3C_CSS_Shared

/// A `<resolution>`: a number of dots per unit, or the math function that computes it
/// (CSS Values Level 4, section 7.4).
public enum Resolution: Sendable, Hashable {

    case dpi(Double)

    case dpcm(Double)

    case dppx(Double)

    case x(Double)

    case calculation(W3C.CSS.Calculation)
}

extension Resolution: CalculationConvertible, SubstitutionConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> Resolution {
        .calculation(calculation)
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> Resolution {
        .calculation(.substitution(substitution))
    }
}

extension Resolution {

    public static let standard = Resolution.dpi(96)

    public static let retina = Resolution.dpi(192)

    public static let print = Resolution.dpi(300)
}

extension Resolution: CustomStringConvertible {

    public var description: String {
        switch self {
        case .dpi(let value): value.formatted(Formatter.Number()) + "dpi"
        case .dpcm(let value): value.formatted(Formatter.Number()) + "dpcm"
        case .dppx(let value): value.formatted(Formatter.Number()) + "dppx"
        case .x(let value): value.formatted(Formatter.Number()) + "x"
        case .calculation(let calculation): calculation.description
        }
    }
}
