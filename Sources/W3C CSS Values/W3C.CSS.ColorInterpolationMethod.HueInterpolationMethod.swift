public import W3C_CSS_Shared

extension W3C.CSS.ColorInterpolationMethod {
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
