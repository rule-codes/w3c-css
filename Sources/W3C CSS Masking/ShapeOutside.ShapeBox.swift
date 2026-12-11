public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.ShapeOutside {
    @frozen public enum ShapeBox: String, Sendable {

        case marginBox = "margin-box"

        case borderBox = "border-box"

        case paddingBox = "padding-box"

        case contentBox = "content-box"
    }
}
