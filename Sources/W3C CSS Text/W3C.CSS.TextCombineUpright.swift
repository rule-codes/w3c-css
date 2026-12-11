public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextCombineUpright: Property {

        case none

        case all

        case digits(Int)

        case global(Global)
    }
}

extension W3C.CSS.TextCombineUpright {
    public static let property: String = "text-combine-upright"
}

extension W3C.CSS.TextCombineUpright: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self = .digits(value)
    }
}

extension W3C.CSS.TextCombineUpright: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .all:
            return "all"

        case .digits(let count):
            return "digits \(count)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TextCombineUpright {

    public static var digits2: W3C.CSS.TextCombineUpright {
        .digits(2)
    }

    public static var digits3: W3C.CSS.TextCombineUpright {
        .digits(3)
    }

    public static var digits4: W3C.CSS.TextCombineUpright {
        .digits(4)
    }
}
