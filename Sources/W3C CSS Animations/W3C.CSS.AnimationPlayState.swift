public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AnimationPlayState: Property {

        case running

        case paused

        case global(Global)
    }
}

extension W3C.CSS.AnimationPlayState {
    public static let property: String = "animation-play-state"
}

extension W3C.CSS.AnimationPlayState: CaseIterable {
    public static let allCases: [W3C.CSS.AnimationPlayState] =
        [.running, .paused] + W3C.CSS.Global.keywords.map { W3C.CSS.AnimationPlayState.global($0) }
}

extension W3C.CSS.AnimationPlayState: CustomStringConvertible {

    public var description: String {
        switch self {
        case .running:
            return "running"

        case .paused:
            return "paused"

        case .global(let global):
            return global.description
        }
    }
}
