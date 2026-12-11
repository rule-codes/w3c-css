public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AnimationDirection: Property {

        case normal

        case reverse

        case alternate

        case alternateReverse

        case global(Global)
    }
}

extension W3C.CSS.AnimationDirection {
    public static let property: String = "animation-direction"
}

extension W3C.CSS.AnimationDirection {
    public static let allCases: [W3C.CSS.AnimationDirection] =
        [
            .normal,
            .reverse,
            .alternate,
            .alternateReverse,
        ] + W3C.CSS.Global.keywords.map(W3C.CSS.AnimationDirection.global)
}

extension W3C.CSS.AnimationDirection: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal: return "normal"
        case .reverse: return "reverse"
        case .alternate: return "alternate"
        case .alternateReverse: return "alternate-reverse"
        case .global(let global): return global.description
        }
    }
}
