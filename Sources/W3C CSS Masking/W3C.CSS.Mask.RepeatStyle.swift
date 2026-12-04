public import W3C_CSS_Images
public import W3C_CSS_Positioning
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Mask {
    public enum RepeatStyle: Sendable, Hashable {

        case repeatX

        case repeatY

        case `repeat`

        case space

        case round

        case noRepeat

        case horizontalVertical(Value, Value)
    }
}
