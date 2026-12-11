public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.ColorProfile {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum RenderingIntent: String, Hashable, Sendable {

        case relativeColorimetric = "relative-colorimetric"

        case absoluteColorimetric = "absolute-colorimetric"

        case perceptual

        case saturation
    }
}
