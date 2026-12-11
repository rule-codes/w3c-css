public import W3C
public import W3C_CSS

extension W3C.CSS.AttributeSelector {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Operator: String, Sendable, Hashable {

        case equal = "="

        case wordMatch = "~="

        case hyphenMatch = "|="

        case startsWith = "^="

        case endsWith = "$="

        case contains = "*="
    }
}
