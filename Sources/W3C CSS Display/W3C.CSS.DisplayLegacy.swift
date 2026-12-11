public import W3C
public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum DisplayLegacy: String, Sendable, Hashable {

        case inlineBlock = "inline-block"

        case inlineTable = "inline-table"

        case inlineFlex = "inline-flex"

        case inlineGrid = "inline-grid"
    }
}

extension W3C.CSS.DisplayLegacy: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}
