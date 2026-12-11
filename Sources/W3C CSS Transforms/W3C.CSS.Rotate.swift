public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Rotate: Property {

        case none

        case z(Angle)

        case axis(Axis, Angle)

        case vector(Double, Double, Double, Angle)

        case global(Global)
    }
}

extension W3C.CSS.Rotate {
    public static let property: String = "rotate"
}

extension W3C.CSS.Rotate {
}

extension W3C.CSS.Rotate {
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .z(let angle):
            return angle.description

        case .axis(let axis, let angle):
            return "\(axis.rawValue) \(angle.description)"

        case .vector(let x, let y, let z, let angle):
            return
                "\(x.formatted(Formatter.Number())) \(y.formatted(Formatter.Number())) \(z.formatted(Formatter.Number())) \(angle.description)"

        case .global(let global):
            return global.description
        }
    }
}
