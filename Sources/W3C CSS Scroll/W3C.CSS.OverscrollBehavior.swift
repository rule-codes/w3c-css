public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum OverscrollBehavior: Property {

        case single(Value)

        case horizontalVertical(Value, Value)

        case global(Global)

    }
}

extension W3C.CSS.OverscrollBehavior {
    public static let property: String = "overscroll-behavior"

    public var description: String {
        switch self {
        case .single(let value):
            return value.rawValue

        case .horizontalVertical(let x, let y):
            return W3C.CSS.Serialization.joined([x, y], separator: " ") { value in value.rawValue }

        case .global(let global):
            return global.description
        }
    }
}
