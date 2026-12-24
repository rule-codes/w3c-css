public import W3C_CSS

extension W3C.CSS.Selector {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Simple: Sendable, Hashable {
        case universal
        case namespacedUniversal(Namespace)
        case nesting
        case type(W3C.CSS.TypeSelector)
        case `class`(String)
        case id(String)
        case attribute(W3C.CSS.AttributeSelector)
        case pseudoClass(Pseudo.Class)
        case pseudoElement(Pseudo.Element)
    }
}

extension W3C.CSS.Selector.Simple: CustomStringConvertible {
    public var description: String {
        switch self {
        case .universal: "*"
        case .namespacedUniversal(let namespace): namespace.description + "*"
        case .nesting: "&"
        case .type(let name): name.description
        case .class(let name): "." + W3C.CSSOM.Ident(name).description
        case .id(let name): "#" + W3C.CSSOM.Ident(name).description
        case .attribute(let attribute): attribute.description
        case .pseudoClass(let pseudo): pseudo.description
        case .pseudoElement(let pseudo): pseudo.description
        }
    }
}
