public import W3C_CSS

extension W3C.CSS.ColorInterpolationMethod {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum RectangularColorSpace: String, Sendable, Hashable, CustomStringConvertible {

        case srgb = "srgb"

        case srgbLinear = "srgb-linear"

        case displayP3 = "display-p3"

        case a98rgb = "a98-rgb"

        case prophotoRgb = "prophoto-rgb"

        case rec2020 = "rec2020"

        case lab = "lab"

        case oklab = "oklab"

        case xyz = "xyz"

        case xyzD50 = "xyz-d50"

        case xyzD65 = "xyz-d65"
    }
}

extension W3C.CSS.ColorInterpolationMethod.RectangularColorSpace {
    public var description: String { rawValue }
}
