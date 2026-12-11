public import W3C_CSS

extension W3C.CSS.FontSynthesis {
    @frozen public enum SynthesisOption: String, Sendable, CustomStringConvertible {

        case weight

        case style

        case smallCaps = "small-caps"

        case position
    }
}
