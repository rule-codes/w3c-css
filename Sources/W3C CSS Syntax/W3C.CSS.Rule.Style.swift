public import W3C_CSS_Selectors
public import W3C_CSS_Shared

extension W3C.CSS.Rule {
    /// A style rule: a selector list, the declarations it applies in the order written, and the rules
    /// nested in it (CSS Nesting Module Level 1, section 2).
    ///
    /// A nested style rule's selector is relative to this rule's: `&:hover` matches where this rule
    /// matches and the element is hovered. A nested group rule, such as `@media`, holds declarations
    /// that apply to this rule's elements where its condition holds.
    public struct Style: Sendable, Hashable {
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
    /// The rule as CSSOM serializes it (CSSOM, section 6.4): declarations on the rule's line, nested
    /// rules after them on lines of their own, indented by two spaces.
    public var description: String {
        guard !rules.isEmpty else {
            return selectors.description + " {" + String(block: declarations) + " }"
        }
        return selectors.description + " {" + String(block: declarations) + String(rules: rules) + "\n}"
    }
}
