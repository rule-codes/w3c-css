public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum TextSpacingOption: String, Sendable, Hashable, CaseIterable {

        case trimStart = "trim-start"

        case trimEnd = "trim-end"

        case trimAll = "trim-all"

        case spaceFirst = "space-first"

        case spaceAll = "space-all"
    }
}
