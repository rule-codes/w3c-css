public import W3C_CSS

extension W3C.CSS.ColorInterpolationMethod {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum HueInterpolationMethod: String, Sendable, Hashable, CustomStringConvertible {

        case shorter = "shorter hue"

        case longer = "longer hue"

        case increasing = "increasing hue"

        case decreasing = "decreasing hue"
    }
}

extension W3C.CSS.ColorInterpolationMethod.HueInterpolationMethod {
    public var description: String { rawValue }
}
