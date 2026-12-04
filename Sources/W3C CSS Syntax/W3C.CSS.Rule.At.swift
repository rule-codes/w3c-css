public import W3C_CSS_Shared

extension W3C.CSS.Rule {
    /// An at-rule: its name, its prelude, and its block when it has one.
    public struct At: Sendable, Hashable {
        public var name: String
        public var prelude: String
        public var block: Block?

        public init(_ name: String, _ prelude: String = "", _ block: Block? = nil) {
            self.name = name
            self.prelude = prelude
            self.block = block
        }
    }
}

extension W3C.CSS.Rule.At {
    /// A group rule: its typed prelude, and the rules it holds.
    public init<Prelude: W3C.CSS.AtRule>(_ prelude: Prelude, _ rules: [W3C.CSS.Rule]) {
        self.init(Prelude.identifier, prelude.prelude, .rules(rules))
    }
}

extension W3C.CSS.Rule.At: CustomStringConvertible {
    /// The rule as CSSOM serializes it (CSSOM, section 6.4): rules in a block on lines of their own,
    /// indented by two spaces; declarations on the rule's line; a rule without a block ends in a semicolon.
    public var description: String {
        let head = "@" + name + (prelude.isEmpty ? "" : " " + prelude)
        switch block {
        case nil: return head + ";"
        case .rules(let rules): return head + " {" + String(rules: rules) + "\n}"
        case .declarations(let declarations): return head + " {" + String(block: declarations) + " }"
        }
    }
}
