public import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Positioning
import W3C_CSS_Values

extension W3C.CSS.Mask {
    @frozen public enum RepeatStyle: Sendable, Hashable {

        case repeatX

        case repeatY

        case `repeat`

        case space

        case round

        case noRepeat

        case horizontalVertical(Value, Value)
    }
}
