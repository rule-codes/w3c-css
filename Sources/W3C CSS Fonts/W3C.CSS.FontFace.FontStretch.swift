public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.FontFace {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum FontStretch: CustomStringConvertible, Hashable, Sendable {

        case value(Int)

        case range(Int, Int)

        case normal

        case ultraCondensed

        case extraCondensed

        case condensed

        case semiCondensed

        case semiExpanded

        case expanded

        case extraExpanded

        case ultraExpanded
    }
}

extension W3C.CSS.FontFace.FontStretch {
    public var description: String {
        switch self {
        case .value(let value):
            return "\(value)%"

        case .range(let min, let max):
            return "\(min)% \(max)%"

        case .normal:
            return "normal"

        case .ultraCondensed:
            return "ultra-condensed"

        case .extraCondensed:
            return "extra-condensed"

        case .condensed:
            return "condensed"

        case .semiCondensed:
            return "semi-condensed"

        case .semiExpanded:
            return "semi-expanded"

        case .expanded:
            return "expanded"

        case .extraExpanded:
            return "extra-expanded"

        case .ultraExpanded:
            return "ultra-expanded"
        }
    }
}
