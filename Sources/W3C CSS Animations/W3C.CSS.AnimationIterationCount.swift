public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AnimationIterationCount: Property {

        case infinite

        case count(Number)

        case global(Global)
    }
}

extension W3C.CSS.AnimationIterationCount {
    public static let property: String = "animation-iteration-count"
}

extension W3C.CSS.AnimationIterationCount: CustomStringConvertible {

    public var description: String {
        switch self {
        case .infinite:
            return "infinite"

        case .count(let count):
            return count.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.AnimationIterationCount: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self =
            if value <= 0 {
                .count(1)
            } else {
                .count(.init(value))
            }
    }

    public init(floatLiteral value: Double) {
        self =
            if value <= 0 {
                .count(1)
            } else {
                .count(.init(value))
            }
    }
}
