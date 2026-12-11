public import W3C_CSS
public import W3C_CSS_Easing
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum AnimationProperty: Sendable, Hashable {

        case name(AnimationName)

        case duration(Time)

        case timingFunction(EasingFunction)

        case delay(Time)

        case iterationCount(AnimationIterationCount)

        case direction(AnimationDirection)

        case fillMode(AnimationFillMode)

        case playState(AnimationPlayState)
    }
}
