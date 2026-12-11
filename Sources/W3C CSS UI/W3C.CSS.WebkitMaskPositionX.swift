public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum WebkitMaskPositionX: Property, LengthPercentageConvertible {

        case left

        case center

        case right

        case lengthPercentage(LengthPercentage)

        case multiple([WebkitMaskPositionX])

        case global(Global)

        public init(_ positions: [WebkitMaskPositionX]) {
            self =
                if positions.count == 1 {
                    positions[0]
                } else {
                    .multiple(positions)
                }
        }
    }
}

extension W3C.CSS.WebkitMaskPositionX: CustomStringConvertible {
    public static let property: String = "-webkit-mask-position-x"

    public var description: String {
        switch self {
        case .left:
            return "left"

        case .center:
            return "center"

        case .right:
            return "right"

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .multiple(let positions):
            return W3C.CSS.Serialization.joined(positions, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.WebkitMaskPositionX {

    public static func values(_ positions: [W3C.CSS.WebkitMaskPositionX]) -> W3C.CSS.WebkitMaskPositionX {
        W3C.CSS.WebkitMaskPositionX(positions)
    }

    public static func values(_ positions: W3C.CSS.WebkitMaskPositionX...) -> W3C.CSS.WebkitMaskPositionX {
        values(positions)
    }
}
