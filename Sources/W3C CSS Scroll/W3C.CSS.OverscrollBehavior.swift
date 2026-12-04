public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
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
            return [x, y].map { value in value.rawValue }.joined(separator: " ")

        case .global(let global):
            return global.description
        }
    }
}
