import Formatter
public import W3C_CSS_Shared

extension W3C.CSS {
    /// A `<resolution>`: a number of dots per unit, or the math function that computes it
    /// (CSS Values Level 4, section 7.4).
    public enum Resolution: Sendable, Hashable {

        case dpi(Double)

        case dpcm(Double)

        case dppx(Double)

        case x(Double)

        case calculation(W3C.CSS.Calculation)
    }
}

extension W3C.CSS.Resolution: W3C.CSS.CalculationConvertible, W3C.CSS.SubstitutionConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> W3C.CSS.Resolution {
        .calculation(calculation)
    }

    public static func substitution(_ substitution: W3C.CSS.Substitution) -> W3C.CSS.Resolution {
        .calculation(.substitution(substitution))
    }
}

extension W3C.CSS.Resolution {

    public static let standard = W3C.CSS.Resolution.dpi(96)

    public static let retina = W3C.CSS.Resolution.dpi(192)

    public static let print = W3C.CSS.Resolution.dpi(300)
}

extension W3C.CSS.Resolution: CustomStringConvertible {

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
