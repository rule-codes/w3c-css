public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum PositionVisibility: Property {

        case always

        case anchorsVisible

        case noOverflow

        case combined([Condition])

        case global(Global)
    }
}

extension W3C.CSS.PositionVisibility {
    public static let property: String = "position-visibility"

    public var description: String {
        switch self {
        case .always:
            return "always"

        case .anchorsVisible:
            return "anchors-visible"

        case .noOverflow:
            return "no-overflow"

        case .combined(let conditions):
            return W3C.CSS.Serialization.joined(conditions, separator: " ") { condition in condition.rawValue }

        case .global(let global):
            return global.description
        }
    }
}
