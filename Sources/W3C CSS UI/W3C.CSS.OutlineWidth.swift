public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum OutlineWidth: Property, LengthConvertible {

        case length(Length)

        case thin

        case medium

        case thick

        case global(Global)
    }
}

extension W3C.CSS.OutlineWidth: CustomStringConvertible {
    public static let property: String = "outline-width"

    public var description: String {
        switch self {
        case .length(let length):
            return length.description

        case .thin:
            return "thin"

        case .medium:
            return "medium"

        case .thick:
            return "thick"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.OutlineWidth: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .px(Double(value))
    }

    public init(floatLiteral value: Double) {
        self = .px(value)
    }
}
