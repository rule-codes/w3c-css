public import W3C_CSS
import W3C_CSS_Selectors
import W3C_CSS_Syntax

extension W3C.CSS.Supports {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum FontTechnology: String, Hashable, Sendable {

        case colorCOLRv0 = "color-COLRv0"
        case colorCOLRv1 = "color-COLRv1"
        case colorSVG = "color-svg"
        case colorSBIX = "color-sbix"
        case colorCBDT = "color-cbdt"

        case featuresOpenType = "features-opentype"
        case featuresAAT = "features-aat"
        case featuresGraphite = "features-graphite"

        case incrementalPatch = "incremental-patch"
        case incrementalRange = "incremental-range"
        case incrementalAuto = "incremental-auto"

        case variations = "variations"
        case palettes = "palettes"
    }
}
