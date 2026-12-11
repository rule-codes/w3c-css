public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TouchAction: Sendable, Hashable, Property {

        case auto

        case none

        case manipulation

        case combined([TouchActionValue])

        case global(Global)
    }
}

extension W3C.CSS.TouchAction: CustomStringConvertible {
    public static let property: String = "touch-action"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .none:
            return "none"

        case .manipulation:
            return "manipulation"

        case .combined(let values):
            if values.isEmpty {
                return "auto"
            }
            return W3C.CSS.Serialization.joined(values, separator: " ") { touchActionValue in touchActionValue.rawValue }

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TouchAction {

    public static func combined(_ values: W3C.CSS.TouchActionValue...) -> Self {
        return .combined(values)
    }
}
