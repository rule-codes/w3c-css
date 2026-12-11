public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.PositionTryFallbacks {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum FallbackOption: Sendable, Hashable {

        case tactic(TryTactic)

        case positionArea(W3C.CSS.PositionArea)

        case customOption(W3C.CSSOM.DashedIdent)
    }
}
