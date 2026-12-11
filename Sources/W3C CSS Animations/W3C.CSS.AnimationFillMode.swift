public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AnimationFillMode: Property {

        case none

        case forwards

        case backwards

        case both

        case global(Global)
    }
}

extension W3C.CSS.AnimationFillMode {
    public static let property: String = "animation-fill-mode"
}

extension W3C.CSS.AnimationFillMode: CaseIterable {
    public static let allCases: [W3C.CSS.AnimationFillMode] =
        [
            .none,
            .forwards,
            .backwards,
            .both,
        ] + W3C.CSS.Global.keywords.compactMap(W3C.CSS.AnimationFillMode.global)
}

extension W3C.CSS.AnimationFillMode: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none: return "none"
        case .forwards: return "forwards"
        case .backwards: return "backwards"
        case .both: return "both"
        case .global(let global): return global.description
        }
    }
}
