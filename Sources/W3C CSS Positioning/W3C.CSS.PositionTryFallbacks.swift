public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum PositionTryFallbacks: Property {

        case none

        case tactic(TryTactic)

        case tactics([TryTactic])

        case positionArea(PositionArea)

        case customOption(W3C.CSSOM.DashedIdent)

        case combined([FallbackOption])

        case global(Global)
    }
}

extension W3C.CSS.PositionTryFallbacks {
    public static let property: String = "position-try-fallbacks"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .tactic(let tryTactic):
            return tryTactic.rawValue

        case .tactics(let tactics):
            return W3C.CSS.Serialization.joined(tactics, separator: ", ") { tryTactic in tryTactic.rawValue }

        case .positionArea(let area):
            return area.description

        case .customOption(let option):
            return option.description

        case .combined(let options):
            return W3C.CSS.Serialization.joined(options, separator: ", ") { $0.description }

        case .global(let global):
            return global.description
        }
    }

    public static func combine(_ options: FallbackOption...) -> W3C.CSS.PositionTryFallbacks {
        .combined(options)
    }
}

extension W3C.CSS.PositionTryFallbacks.FallbackOption {

    var description: String {
        switch self {
        case .tactic(let tryTactic):
            return tryTactic.rawValue

        case .positionArea(let area):
            return area.description

        case .customOption(let option):
            return option.description
        }
    }
}
