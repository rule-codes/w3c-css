public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum MozOsxFontSmoothing: Property {

        case auto

        case grayscale

        case global(Global)
    }
}
