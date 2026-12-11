public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AnimationComposition: Property {

        case replace

        case add

        case accumulate

        case global(Global)
    }
}

extension W3C.CSS.AnimationComposition {
    public static let property: String = "animation-composition"
}

extension W3C.CSS.AnimationComposition: CaseIterable {
    public static let allCases: [W3C.CSS.AnimationComposition] =
        [.replace, .add, .accumulate] + W3C.CSS.Global.keywords.map(W3C.CSS.AnimationComposition.global)
}

extension W3C.CSS.AnimationComposition: CustomStringConvertible {

    public var description: String {
        switch self {
        case .replace:
            return "replace"

        case .add:
            return "add"

        case .accumulate:
            return "accumulate"

        case .global(let global):
            return global.description
        }
    }
}
