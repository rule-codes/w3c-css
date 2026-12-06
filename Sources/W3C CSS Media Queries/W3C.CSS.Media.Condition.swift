public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Media {
    /// A media condition: features joined by `and`, `or` and `not`, nested as they are meant.
    public indirect enum Condition: Sendable, Hashable {
        case feature(String, String? = nil)
        case not(Condition)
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
        case .and(let conditions): W3C.CSS.Serialization.joined(conditions, separator: " and ", \.inParens)
        case .or(let conditions): W3C.CSS.Serialization.joined(conditions, separator: " or ", \.inParens)
        }
    }

    /// The condition where a `<media-in-parens>` goes: a feature as it is, anything else in parentheses.
    var inParens: String {
        switch self {
        case .feature: description
        case .and(let conditions) where conditions.count == 1: conditions[0].inParens
        case .or(let conditions) where conditions.count == 1: conditions[0].inParens
        default: "(" + description + ")"
        }
    }

    /// The condition after a media type's `and`, where `or` and `not` must be in parentheses.
    var withoutOr: String {
        switch self {
        case .and: description
        default: inParens
        }
    }

    func and(_ other: Self) -> Self {
        let left: [Self] = if case .and(let conditions) = self { conditions } else { [self] }
        let right: [Self] = if case .and(let conditions) = other { conditions } else { [other] }
        return .and(left + right)
    }

    func or(_ other: Self) -> Self {
        let left: [Self] = if case .or(let conditions) = self { conditions } else { [self] }
        let right: [Self] = if case .or(let conditions) = other { conditions } else { [other] }
        return .or(left + right)
    }
}
