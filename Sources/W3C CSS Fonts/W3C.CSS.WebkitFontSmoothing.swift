public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum WebkitFontSmoothing: Property {

        case auto

        case none

        case antialiased

        case subpixelAntialiased

        case global(Global)
    }
}
