public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextAnchor: Property {

        case start

        case middle

        case end

        case global(Global)
    }
}

extension W3C.CSS.TextAnchor {
    public static let property: String = "text-anchor"
}

extension W3C.CSS.TextAnchor: CustomStringConvertible {
    public var description: String {
        switch self {
        case .start:
            return "start"

        case .middle:
            return "middle"

        case .end:
            return "end"

        case .global(let global):
            return global.description
        }
    }
}
