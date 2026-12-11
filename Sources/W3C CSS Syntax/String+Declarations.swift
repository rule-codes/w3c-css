internal import W3C_CSS

extension String {
    init(block declarations: [W3C.CSS.Declaration]) {
        self = declarations.reduce(into: "") { text, declaration in
            text += " " + declaration.name.text + ": " + declaration.value
            text += (declaration.isImportant ? " !important" : "") + ";"
        }
    }

    init(rules: [W3C.CSS.Rule]) {
        self = rules.reduce(into: "") { text, rule in
            for line in rule.description.split(separator: "\n", omittingEmptySubsequences: false) {
                text += "\n  " + line
            }
        }
    }
}
