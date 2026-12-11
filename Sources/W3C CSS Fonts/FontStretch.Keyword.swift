public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.FontStretch {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Keyword: String, Sendable, Hashable {

        case ultraCondensed = "ultra-condensed"

        case extraCondensed = "extra-condensed"

        case condensed

        case semiCondensed = "semi-condensed"

        case normal

        case semiExpanded = "semi-expanded"

        case expanded

        case extraExpanded = "extra-expanded"

        case ultraExpanded = "ultra-expanded"
    }
}
