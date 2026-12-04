public import W3C_CSS_Shared

extension W3C.CSS.ColorInterpolationMethod {
    public enum PolarColorSpace: String, Sendable, Hashable, CustomStringConvertible {

        case hsl

        case hwb

        case lch

        case oklch
    }
}

extension W3C.CSS.ColorInterpolationMethod.PolarColorSpace {
    public var description: String { rawValue }
}
