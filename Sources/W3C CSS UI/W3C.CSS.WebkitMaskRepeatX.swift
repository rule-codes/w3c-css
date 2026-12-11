public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum WebkitMaskRepeatX: Property {

        case `repeat`

        case noRepeat

        case space

        case round

        case multiple([WebkitMaskRepeatX])

        case global(Global)

        public init(_ repeats: [WebkitMaskRepeatX]) {
            self =
                if repeats.count == 1 {
                    repeats[0]
                } else {
                    .multiple(repeats)
                }
        }
    }
}

extension W3C.CSS.WebkitMaskRepeatX: CustomStringConvertible {
    public static let property: String = "-webkit-mask-repeat-x"

    public var description: String {
        switch self {
        case .repeat:
            return "repeat"

        case .noRepeat:
            return "no-repeat"

        case .space:
            return "space"

        case .round:
            return "round"

        case .multiple(let repeats):
            return W3C.CSS.Serialization.joined(repeats, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.WebkitMaskRepeatX {

    public static let `default` = W3C.CSS.WebkitMaskRepeatX.repeat

    public static func values(_ repeats: [W3C.CSS.WebkitMaskRepeatX]) -> W3C.CSS.WebkitMaskRepeatX {
        W3C.CSS.WebkitMaskRepeatX(repeats)
    }

    public static func values(_ repeats: W3C.CSS.WebkitMaskRepeatX...) -> W3C.CSS.WebkitMaskRepeatX {
        values(repeats)
    }
}
