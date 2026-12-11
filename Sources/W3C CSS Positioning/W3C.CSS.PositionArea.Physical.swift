public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.PositionArea {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Physical: String, Sendable, Hashable {

        case top
        case center
        case bottom
        case spanTop = "span-top"
        case spanBottom = "span-bottom"
        case yStart = "y-start"
        case yEnd = "y-end"
        case spanYStart = "span-y-start"
        case spanYEnd = "span-y-end"
        case ySelfStart = "y-self-start"
        case ySelfEnd = "y-self-end"
        case spanYSelfStart = "span-y-self-start"
        case spanYSelfEnd = "span-y-self-end"

        case left
        case right
        case spanLeft = "span-left"
        case spanRight = "span-right"
        case xStart = "x-start"
        case xEnd = "x-end"
        case spanXStart = "span-x-start"
        case spanXEnd = "span-x-end"
        case xSelfStart = "x-self-start"
        case xSelfEnd = "x-self-end"
        case spanXSelfStart = "span-x-self-start"
        case spanXSelfEnd = "span-x-self-end"

        case spanAll = "span-all"
    }
}
