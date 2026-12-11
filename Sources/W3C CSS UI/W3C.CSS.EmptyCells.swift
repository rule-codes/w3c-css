public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum EmptyCells: Property {

        case show

        case hide

        case global(Global)
    }
}

extension W3C.CSS.EmptyCells {
    public static let property: String = "empty-cells"

    public var description: String {
        switch self {
        case .show:
            return "show"

        case .hide:
            return "hide"

        case .global(let value):
            return value.description
        }
    }
}
