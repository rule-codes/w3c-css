public import Cardinal
public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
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

    @available(*, deprecated, message: "rewrite: columns(Cardinal(UInt(clamping: $0)))")
    @_disfavoredOverload
    public static func columns(_ count: some BinaryInteger) -> W3C.CSS.ColumnCount {
        columns(Cardinal(UInt(clamping: count)))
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
