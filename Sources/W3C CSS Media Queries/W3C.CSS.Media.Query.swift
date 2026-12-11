public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Media {
    @frozen public enum Query: Sendable, Hashable {
        case type(Category, Modifier? = nil, Condition? = nil)
        case condition(Condition)
    }
}

extension W3C.CSS.Media.Query: CustomStringConvertible {
    public var description: String {
        switch self {
        case .condition(let condition):
            return condition.description

        case .type(.all, nil, let condition?):
            return condition.description

        case .type(let category, let modifier, let condition):
            let head = (modifier.map { modifier in modifier.rawValue + " " } ?? "") + category.rawValue
            return head + (condition.map { " and " + $0.withoutOr } ?? "")
        }
    }

    func and(_ other: Self) -> Self {
        func joined(_ lhs: W3C.CSS.Media.Condition?, _ rhs: W3C.CSS.Media.Condition?) -> W3C.CSS.Media.Condition? {
            switch (lhs, rhs) {
            case (nil, let condition), (let condition, nil): condition
            case (let lhs?, let rhs?): lhs.and(rhs)
            }
        }
        switch (self, other) {
        case (.condition(let lhs), .condition(let rhs)):
            return .condition(lhs.and(rhs))

        case (.type(let type, let modifier, let lhs), .condition(let rhs)),
            (.condition(let rhs), .type(let type, let modifier, let lhs)):
            return .type(type, modifier, joined(lhs, rhs))

        case (.type(let type, .not, let lhs), .type(let otherType, .not, let rhs)) where type == otherType:
            guard let lhs, let rhs else { return .type(type, .not) }
            return .type(type, .not, .or([lhs, rhs]))

        case (.type(let type, let modifier, let lhs), .type(_, let otherModifier, let rhs)):
            return .type(type, modifier ?? otherModifier, joined(lhs, rhs))
        }
    }

    var negated: Self {
        switch self {
        case .condition(let condition): .condition(.not(condition))
        case .type(let type, .not, let condition): .type(type, nil, condition)
        case .type(let type, _, let condition): .type(type, .not, condition)
        }
    }
}
