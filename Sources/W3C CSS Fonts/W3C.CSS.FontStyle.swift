public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontStyle: Property {

        case normal

        case italic

        case oblique

        case obliqueAngle(Double)

        case global(Global)
    }
}

extension W3C.CSS.FontStyle {
    public static let property: String = "font-style"

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .italic:
            return "italic"

        case .oblique:
            return "oblique"

        case .obliqueAngle(let degrees):

            let clampedDegrees = Swift.max(-90, Swift.min(90, degrees))
            return "oblique \(clampedDegrees)deg"

        case .global(let value):
            return value.description
        }
    }
}
