public import Cardinal
public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ColumnCount: Property {

        case auto

        case count(Int)

        case global(Global)
    }
}

extension W3C.CSS.ColumnCount {
    public static let property: String = "column-count"

    public static func columns(_ count: Cardinal) -> W3C.CSS.ColumnCount {

        return .count(Swift.max(1, Int(clamping: count)))
    }

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .count(let count):
            return "\(count)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.ColumnCount: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .count(Swift.max(1, value))
    }
}
