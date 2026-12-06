public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Container {
    /// A container query: features joined by `and`, `or` and `not`, nested as they are meant.
    public indirect enum Condition: Sendable, Hashable {
        case size(SizeFeature, SizeComparison)
        case aspectRatio(RatioComparison)
        case orientation(Orientation)
        case scrollState(ScrollState)
        case style(W3C.CSS.Declaration)
        case not(Condition)
        case and([Condition])
        case or([Condition])
    }

}

extension W3C.CSS.Container.Condition {
    public static func width(_ comparison: W3C.CSS.Container.SizeComparison) -> Self { .size(.width, comparison) }

    public static func height(_ comparison: W3C.CSS.Container.SizeComparison) -> Self { .size(.height, comparison) }

    public static func inlineSize(_ comparison: W3C.CSS.Container.SizeComparison) -> Self { .size(.inlineSize, comparison) }

    public static func blockSize(_ comparison: W3C.CSS.Container.SizeComparison) -> Self { .size(.blockSize, comparison) }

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

extension W3C.CSS.Container.Condition: CustomStringConvertible {
    public var description: String {
        switch self {
        case .size(let sizeFeature, let comparison): "(" + comparison.serialized(sizeFeature.rawValue) + ")"
        case .aspectRatio(let comparison): "(" + comparison.serialized + ")"
        case .orientation(let orientation): "(orientation: \(orientation.rawValue))"
        case .scrollState(let state): "scroll-state(\(state.description))"
        case .style(let declaration): "style(\(declaration.name.text): \(declaration.value))"
        case .not(let condition): "not " + condition.inParens
        case .and(let conditions): W3C.CSS.Serialization.joined(conditions, separator: " and ", \.inParens)
        case .or(let conditions): W3C.CSS.Serialization.joined(conditions, separator: " or ", \.inParens)
        }
    }

    /// The condition where a `<query-in-parens>` goes: a feature as it is, anything else in parentheses.
    var inParens: String {
        switch self {
        case .not: "(" + description + ")"

        case .and(let conditions), .or(let conditions):
            conditions.count == 1 ? conditions[0].inParens : "(" + description + ")"

        default: description
        }
    }
}
