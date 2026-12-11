public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MathDepth: Property {

        case autoAdd

        case add(Int)

        case absolute(Int)

        case global(Global)
    }
}

extension W3C.CSS.MathDepth {
    public static let property: String = "math-depth"
    public var description: String {
        switch self {
        case .autoAdd:
            return "auto-add"

        case .add(let value):
            return "add(\(value))"

        case .absolute(let value):
            return "\(value)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MathDepth {

    public static var zero: W3C.CSS.MathDepth {
        .absolute(0)
    }

    public static var increaseByOne: W3C.CSS.MathDepth {
        .add(1)
    }

    public static var decreaseByOne: W3C.CSS.MathDepth {
        .add(-1)
    }
}
