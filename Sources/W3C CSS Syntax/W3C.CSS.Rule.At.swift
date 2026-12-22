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
        var text = ""
        text.reserveCapacity(3 + name.utf8.count + prelude.utf8.count)
        text += "@"
        text += name
        if !prelude.isEmpty { W3C.CSS.Serialization.append(prelude, to: &text) }
        switch block {
        case nil:
            text += ";"

        case .rules(let rules):
            text += " {"
            text += String(rules: rules)
            text += "\n}"

        case .declarations(let declarations):
            text += " {"
            text += String(block: declarations)
            text += " }"
        }
        return text
    }
}
