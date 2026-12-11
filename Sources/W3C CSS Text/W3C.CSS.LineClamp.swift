public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum LineClamp: Property {

        case none

        case lines(Int)

        case global(Global)
    }
}

extension W3C.CSS.LineClamp {
    public static let property: String = "line-clamp"
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .lines(let count):

            let safeCount = Swift.max(1, count)
            return "\(safeCount)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.LineClamp: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .lines(value)
    }
}
