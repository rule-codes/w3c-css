public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum WebkitMaskPositionY: Property, LengthPercentageConvertible {

        case top

        case center

        case bottom

        case lengthPercentage(LengthPercentage)

        case multiple([WebkitMaskPositionY])

        case global(Global)

        public init(_ positions: [WebkitMaskPositionY]) {
            self =
                if positions.count == 1 {
                    positions[0]
                } else {
                    .multiple(positions)
                }
        }
    }
}

extension W3C.CSS.WebkitMaskPositionY: CustomStringConvertible {
    public static let property: String = "-webkit-mask-position-y"

    public var description: String {
        switch self {
        case .top:
            return "top"

        case .center:
            return "center"

        case .bottom:
            return "bottom"

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .multiple(let positions):
            return W3C.CSS.Serialization.joined(positions, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.WebkitMaskPositionY {

    public static func values(_ positions: [W3C.CSS.WebkitMaskPositionY]) -> W3C.CSS.WebkitMaskPositionY {
        W3C.CSS.WebkitMaskPositionY(positions)
    }

    public static func values(_ positions: W3C.CSS.WebkitMaskPositionY...) -> W3C.CSS.WebkitMaskPositionY {
        values(positions)
    }
}
