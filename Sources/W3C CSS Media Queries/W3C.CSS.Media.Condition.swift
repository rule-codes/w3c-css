public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Media {
    @frozen public enum Condition: Sendable, Hashable {
        case feature(String, String? = nil)
        indirect case not(Condition)
        case and([Condition])
        case or([Condition])
    }
}

extension W3C.CSS.Media.Condition: CustomStringConvertible {
    public var description: String {
        switch self {
        case .feature(let name, nil): "(\(name))"
        case .feature(let name, let value?): "(\(name): \(value))"
        case .not(let condition): "not " + condition.inParens
        case .and(let conditions): W3C.CSS.Serialization.joined(conditions, separator: " and ", { $0.inParens })
        case .or(let conditions): W3C.CSS.Serialization.joined(conditions, separator: " or ", { $0.inParens })
        }
    }

    var inParens: String {
        switch self {
        case .feature: description

        case .and(let conditions), .or(let conditions):
            if let only = conditions.first, conditions.count == 1 { only.inParens } else { "(" + description + ")" }

        case .not: "(" + description + ")"
        }
    }

    var withoutOr: String {
        switch self {
        case .and: description
        default: inParens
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
}
