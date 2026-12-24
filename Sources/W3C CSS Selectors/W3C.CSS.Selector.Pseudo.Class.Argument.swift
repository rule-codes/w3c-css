public import W3C_CSS

extension W3C.CSS.Selector.Pseudo.Class {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Argument: Sendable, Hashable {
        case selectors(W3C.CSS.Selector.List)
        case relative([W3C.CSS.Selector.Relative])
        case nth(W3C.CSS.Selector.Nth, of: W3C.CSS.Selector.List? = nil)
        case identifier(String)
        case identifiers([String])
        case value(String)
    }
}

extension W3C.CSS.Selector.Pseudo.Class.Argument: CustomStringConvertible {
    public var description: String {
        switch self {
        case .selectors(let list): list.description
        case .relative(let selectors): W3C.CSS.Serialization.joined(selectors, separator: ", ")
        case .nth(let nth, let list): nth.description + (list.map { " of " + $0.description } ?? "")
        case .identifier(let name): W3C.CSSOM.Ident(name).description
        case .identifiers(let names): W3C.CSS.Serialization.joined(names, separator: ", ") { W3C.CSSOM.Ident($0).description }
        case .value(let text): text
        }
    }
}
