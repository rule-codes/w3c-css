public import W3C_CSS

extension W3C.CSS.FontSizeAdjust {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Metric: String, Sendable, CustomStringConvertible {

        case exHeight = "ex-height"

        case capHeight = "cap-height"

        case chWidth = "ch-width"

        case icWidth = "ic-width"

        case icHeight = "ic-height"
    }
}
