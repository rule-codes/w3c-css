public import W3C_CSS

extension W3C.CSS.Selector {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Combinator: Sendable, Hashable {
        case descendant
        case child
        case next
        case subsequent
        case column
    }
}

extension W3C.CSS.Selector.Combinator: CustomStringConvertible {
    public var description: String {
        switch self {
        case .descendant: " "
        case .child: ">"
        case .next: "+"
        case .subsequent: "~"
        case .column: "||"
        }
    }
}
