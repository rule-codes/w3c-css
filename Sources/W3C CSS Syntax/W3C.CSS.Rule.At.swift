public import W3C_CSS

extension W3C.CSS.Rule {
    @frozen public struct At: Sendable, Hashable {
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
    public init<Prelude: W3C.CSS.AtRule>(_ prelude: Prelude, _ rules: [W3C.CSS.Rule]) {
        self.init(Prelude.identifier, prelude.prelude, .rules(rules))
    }
}

extension W3C.CSS.Rule.At: CustomStringConvertible {
    public var description: String {
        let head = "@" + name + (prelude.isEmpty ? "" : " " + prelude)
        switch block {
        case nil: return head + ";"
        case .rules(let rules): return head + " {" + String(rules: rules) + "\n}"
        case .declarations(let declarations): return head + " {" + String(block: declarations) + " }"
        }
    }
}
