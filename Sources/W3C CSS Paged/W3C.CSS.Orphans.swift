public import Cardinal
public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Orphans: Property {

        case value(Int)

        case global(Global)
    }
}

extension W3C.CSS.Orphans {
    public static let property: String = "orphans"
}

extension W3C.CSS.Orphans: CustomStringConvertible {

    public var description: String {
        switch self {
        case .value(let value):
            return "\(Swift.max(1, value))"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Orphans {

    public static func lines(_ count: Cardinal) -> W3C.CSS.Orphans {
        .value(Swift.max(1, Int(clamping: count)))
    }

    public static let defaultValue: W3C.CSS.Orphans = .value(2)
}

extension W3C.CSS.Orphans: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .value(Swift.max(1, value))
    }
}
