public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum MathShift: Property {

        case normal

        case compact

        case global(Global)
    }
}

extension W3C.CSS.MathShift {
    public static let property: String = "math-shift"
    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .compact:
            return "compact"

        case .global(let global):
            return global.description
        }
    }
}
