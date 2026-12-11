public import W3C_CSS

extension W3C.CSS {
    public protocol AtRule: Hashable, Sendable {
        static var identifier: String { get }

        var prelude: String { get }
    }
}

extension W3C.CSS.AtRule {
    public var rawValue: String {
        "@" + Self.identifier + (prelude.isEmpty ? "" : " " + prelude)
    }
}
