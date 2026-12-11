public import W3C_CSS

extension W3C.CSS.ColorInterpolationMethod {
    @frozen public enum PolarColorSpace: String, Sendable, Hashable, CustomStringConvertible {

        case hsl

        case hwb

        case lch

        case oklch
    }
}

extension W3C.CSS.ColorInterpolationMethod.PolarColorSpace {
    public var description: String { rawValue }
}
