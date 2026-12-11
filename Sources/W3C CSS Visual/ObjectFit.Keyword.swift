public import W3C_CSS

extension W3C.CSS.ObjectFit {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Keyword: Sendable, Hashable, CustomStringConvertible {

        case contain

        case cover

        case fill

        case none

        case scaleDown
    }
}
