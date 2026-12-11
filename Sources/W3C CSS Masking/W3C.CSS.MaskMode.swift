public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MaskMode: Property {

        case alpha

        case luminance

        case matchSource

        case multiple([MaskingMode])

        case global(Global)
    }
}

extension W3C.CSS.MaskMode {
    public static let property: String = "mask-mode"

}

extension W3C.CSS.MaskMode: CustomStringConvertible {

    public var description: String {
        switch self {
        case .alpha:
            return "alpha"

        case .luminance:
            return "luminance"

        case .matchSource:
            return "match-source"

        case .multiple(let modes):
            return W3C.CSS.Serialization.joined(modes, separator: ", ") { maskingMode in maskingMode.rawValue }

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MaskMode {

    public static let `default` = W3C.CSS.MaskMode.matchSource

    public static func values(_ modes: [MaskingMode]) -> W3C.CSS.MaskMode {
        if modes.count == 1 {
            switch modes[0] {
            case .alpha: return .alpha
            case .luminance: return .luminance
            case .matchSource: return .matchSource
            }
        }
        return .multiple(modes)
    }

    public static func values(_ modes: MaskingMode...) -> W3C.CSS.MaskMode {
        values(modes)
    }
}
