public import W3C_CSS

extension W3C.CSS {
    public protocol AtRule: Hashable, Sendable {
        static var identifier: String { get }

        var prelude: String { get }
    }
}

extension W3C.CSS.AtRule {
    public var rawValue: String {
        let prelude = prelude
        var text = "@"
        text += Self.identifier
        if !prelude.isEmpty { W3C.CSS.Serialization.append(prelude, to: &text) }
        return text
    }
}
