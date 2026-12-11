public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BackgroundBlendMode: Property {

        case single(W3C.Compositing.BlendMode)

        case multiple([W3C.Compositing.BlendMode])

        case global(Global)

        public init(_ mode: W3C.Compositing.BlendMode) {
            self = .single(mode)
        }
    }
}

extension W3C.CSS.BackgroundBlendMode {
    public static let property: String = "background-blend-mode"
}

extension W3C.CSS.BackgroundBlendMode: CustomStringConvertible {

    public var description: String {
        switch self {
        case .single(let mode):
            return mode.description

        case .multiple(let modes):
            return W3C.CSS.Serialization.joined(modes, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BackgroundBlendMode {

    public static let `default` = W3C.CSS.BackgroundBlendMode(.normal)

    public static func values(_ modes: [W3C.Compositing.BlendMode]) -> W3C.CSS.BackgroundBlendMode {
        if modes.count == 1 {
            return .single(modes[0])
        }
        return .multiple(modes)
    }

    public static func values(_ modes: W3C.Compositing.BlendMode...) -> W3C.CSS.BackgroundBlendMode {
        values(modes)
    }

    public static let normal = W3C.CSS.BackgroundBlendMode(.normal)

    public static let multiply = W3C.CSS.BackgroundBlendMode(.multiply)

    public static let screen = W3C.CSS.BackgroundBlendMode(.screen)

    public static let overlay = W3C.CSS.BackgroundBlendMode(.overlay)

    public static let darken = W3C.CSS.BackgroundBlendMode(.darken)

    public static let lighten = W3C.CSS.BackgroundBlendMode(.lighten)

    public static let colorDodge = W3C.CSS.BackgroundBlendMode(.colorDodge)

    public static let colorBurn = W3C.CSS.BackgroundBlendMode(.colorBurn)

    public static let hardLight = W3C.CSS.BackgroundBlendMode(.hardLight)

    public static let softLight = W3C.CSS.BackgroundBlendMode(.softLight)

    public static let difference = W3C.CSS.BackgroundBlendMode(.difference)

    public static let exclusion = W3C.CSS.BackgroundBlendMode(.exclusion)

    public static let hue = W3C.CSS.BackgroundBlendMode(.hue)

    public static let saturation = W3C.CSS.BackgroundBlendMode(.saturation)

    public static let color = W3C.CSS.BackgroundBlendMode(.color)

    public static let luminosity = W3C.CSS.BackgroundBlendMode(.luminosity)
}
