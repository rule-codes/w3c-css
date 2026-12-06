public import W3C_CSS
public import W3C_CSS_Selectors
import W3C_CSS_Syntax

extension W3C.CSS.Supports {
    public indirect enum Condition: Sendable, Hashable {
        case declaration(W3C.CSS.Declaration)
        case selector(W3C.CSS.Selector)
        case fontTech(FontTechnology)
        case fontFormat(FontFormat)
        case not(Condition)
        case and([Condition])
        case or([Condition])
    }
}

extension W3C.CSS.Supports.Condition: CustomStringConvertible {
    public var description: String {
        switch self {
        case .declaration(let declaration):
            "(\(declaration.name.text): \(declaration.value)\(declaration.isImportant ? " !important" : ""))"

        case .selector(let selector): "selector(\(selector))"
        case .fontTech(let fontTechnology): "font-tech(\(fontTechnology.rawValue))"
        case .fontFormat(let fontFormat): "font-format(\(fontFormat.rawValue))"
        case .not(let condition): "not " + condition.inParens
        case .and(let conditions): W3C.CSS.Serialization.joined(conditions, separator: " and ", \.inParens)
        case .or(let conditions): W3C.CSS.Serialization.joined(conditions, separator: " or ", \.inParens)
        }
    }

    /// The condition where a `<supports-in-parens>` goes: a feature as it is, anything else in parentheses.
    var inParens: String {
        switch self {
        case .declaration, .selector, .fontTech, .fontFormat: description
        case .and(let conditions) where conditions.count == 1: conditions[0].inParens
        case .or(let conditions) where conditions.count == 1: conditions[0].inParens
        default: "(" + description + ")"
        }
    }
}
