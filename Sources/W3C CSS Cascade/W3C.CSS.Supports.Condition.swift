public import W3C_CSS
public import W3C_CSS_Selectors
import W3C_CSS_Syntax

extension W3C.CSS.Supports {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Condition: Sendable, Hashable {
        case declaration(W3C.CSS.Declaration)
        case selector(W3C.CSS.Selector)
        case fontTech(FontTechnology)
        case fontFormat(FontFormat)
        indirect case not(Condition)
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
        case .and(let conditions): W3C.CSS.Serialization.joined(conditions, separator: " and ", { $0.inParens })
        case .or(let conditions): W3C.CSS.Serialization.joined(conditions, separator: " or ", { $0.inParens })
        }
    }

    var inParens: String {
        switch self {
        case .declaration, .selector, .fontTech, .fontFormat: description

        case .and(let conditions), .or(let conditions):
            if let only = conditions.first, conditions.count == 1 { only.inParens } else { "(" + description + ")" }

        case .not: "(" + description + ")"
        }
    }

    func and(_ other: Self) -> Self {
        switch (self, other) {
        case (.and(let left), .and(let right)): .and(left + right)
        case (.and(let left), _): .and(left + CollectionOfOne(other))
        case (_, .and(let right)): .and(CollectionOfOne(self) + right)
        default: .and([self, other])
        }
    }

    func or(_ other: Self) -> Self {
        switch (self, other) {
        case (.or(let left), .or(let right)): .or(left + right)
        case (.or(let left), _): .or(left + CollectionOfOne(other))
        case (_, .or(let right)): .or(CollectionOfOne(self) + right)
        default: .or([self, other])
        }
    }
}
