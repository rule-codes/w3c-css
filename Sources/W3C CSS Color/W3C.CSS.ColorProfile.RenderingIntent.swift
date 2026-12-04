public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.ColorProfile {
    public enum RenderingIntent: String, Hashable, Sendable {

        case relativeColorimetric = "relative-colorimetric"

        case absoluteColorimetric = "absolute-colorimetric"

        case perceptual

        case saturation
    }
}
