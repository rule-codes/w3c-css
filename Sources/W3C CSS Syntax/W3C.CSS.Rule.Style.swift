public import W3C_CSS
public import W3C_CSS_Selectors

extension W3C.CSS.Rule {
    @frozen public struct Style: Sendable, Hashable {
        public var selectors: W3C.CSS.Selector.List
        public var declarations: [W3C.CSS.Declaration]
        public var rules: [W3C.CSS.Rule]

        public init(
            _ selectors: W3C.CSS.Selector.List,
            _ declarations: [W3C.CSS.Declaration],
            rules: [W3C.CSS.Rule] = []
        ) {
            self.selectors = selectors
            self.declarations = declarations
            self.rules = rules
        }
    }
}

extension W3C.CSS.Rule.Style: CustomStringConvertible {
    public var description: String {
        guard !rules.isEmpty else {
            return selectors.description + " {" + String(block: declarations) + " }"
        }
        return selectors.description + " {" + String(block: declarations) + String(rules: rules) + "\n}"
    }
}
