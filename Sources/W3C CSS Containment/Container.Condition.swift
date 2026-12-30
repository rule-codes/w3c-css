public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Container {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Condition: Sendable, Hashable {
        case size(SizeFeature, SizeComparison)
        case aspectRatio(RatioComparison)
        case orientation(Orientation)
        case scrollState(ScrollState)
        case style(W3C.CSS.Declaration)
        indirect case not(Condition)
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

extension W3C.CSS.Container.Condition: CustomStringConvertible {
    public var description: String {
        switch self {
        case .size(let sizeFeature, let comparison): "(" + comparison.serialized(sizeFeature.rawValue) + ")"
        case .aspectRatio(let comparison): "(" + comparison.serialized + ")"

        case .orientation(let orientation):
            W3C.CSS.Serialization.function("") { text in
                text += "orientation: "
                text += orientation.rawValue
            }

        case .scrollState(let state): "scroll-state(\(state.description))"
        case .style(let declaration): "style(\(declaration.name.text): \(declaration.value))"
        case .not(let condition): "not " + condition.inParens
        case .and(let conditions): W3C.CSS.Serialization.joined(conditions, separator: " and ", { $0.inParens })
        case .or(let conditions): W3C.CSS.Serialization.joined(conditions, separator: " or ", { $0.inParens })
        }
    }

    var inParens: String {
        switch self {
        case .not: "(" + description + ")"

        case .and(let conditions), .or(let conditions):
            conditions.count == 1 ? conditions[0].inParens : "(" + description + ")"

        default: description
        }
    }
}
