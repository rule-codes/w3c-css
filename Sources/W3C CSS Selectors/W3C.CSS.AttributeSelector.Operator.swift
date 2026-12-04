public import W3C
public import W3C_CSS_Shared

extension W3C.CSS.AttributeSelector {
    public enum Operator: String, Sendable, Hashable {

        case equal = "="

        case wordMatch = "~="

        case hyphenMatch = "|="

        case startsWith = "^="

        case endsWith = "$="

        case contains = "*="
    }
}
