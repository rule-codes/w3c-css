public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.BackgroundRepeat {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum RepeatStyle: String, Sendable, Hashable {

        case `repeat` = "repeat"

        case noRepeat = "no-repeat"

        case repeatX = "repeat-x"

        case repeatY = "repeat-y"

        case space = "space"

        case round = "round"
    }
}
