public import W3C_CSS_Shared

extension W3C.CSS {
    /// The prelude of an at-rule, kept as a value and serialized when the rule is written.
    public protocol AtRule: Hashable, Sendable {
        /// The at-rule's name, without its `@`.
        static var identifier: String { get }

        /// The prelude between the name and the block, serialized; empty where the rule has none.
        var prelude: String { get }
    }
}

extension W3C.CSS.AtRule {
    /// The at-rule's head: `@`, its name and its prelude.
    public var rawValue: String {
        "@" + Self.identifier + (prelude.isEmpty ? "" : " " + prelude)
    }
}

