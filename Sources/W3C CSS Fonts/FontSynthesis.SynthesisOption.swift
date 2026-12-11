public import W3C_CSS

extension W3C.CSS.FontSynthesis {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum SynthesisOption: String, Sendable, CustomStringConvertible {

        case weight

        case style

        case smallCaps = "small-caps"

        case position
    }
}
