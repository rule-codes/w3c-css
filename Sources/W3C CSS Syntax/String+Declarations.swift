internal import W3C_CSS_Shared

extension String {
    /// A declaration block as CSSOM serializes it, after the opening brace: each declaration
    /// as `property: value;`, `!important` where set, every one led by a space (CSSOM, section 6.6).
    init(block declarations: [W3C.CSS.Declaration]) {
        self = declarations.reduce(into: "") { text, declaration in
            text += " " + declaration.name.text + ": " + declaration.value
            text += (declaration.isImportant ? " !important" : "") + ";"
        }
    }

    /// The rules of a block, each on a line of its own and every line indented by two spaces.
    init(rules: [W3C.CSS.Rule]) {
        self = rules.reduce(into: "") { text, rule in
            text +=
                "\n"
                + rule.description.split(separator: "\n", omittingEmptySubsequences: false)
                .map { "  " + $0 }.joined(separator: "\n")
        }
    }
}
