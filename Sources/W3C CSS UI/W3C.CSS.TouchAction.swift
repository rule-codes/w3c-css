public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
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
            return values.map { touchActionValue in touchActionValue.rawValue }.joined(separator: " ")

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
