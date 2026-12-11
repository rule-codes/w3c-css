public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BackgroundPosition: Property {

        case single(Position)

        case multiple([Position])

        case global(Global)

        public init(_ position: Position) {
            self = .single(position)
        }

        public init(_ positions: [Position]) {
            self =
                if positions.count == 1 {
                    .single(positions[0])
                } else {
                    .multiple(positions)
                }
        }
    }
}

extension W3C.CSS.BackgroundPosition {
    public static let property: String = "background-position"
}

extension W3C.CSS.BackgroundPosition: CustomStringConvertible {

    public var description: String {
        switch self {
        case .single(let position):
            return position.description

        case .multiple(let positions):
            return W3C.CSS.Serialization.joined(positions, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BackgroundPosition {

    public static let `default` = W3C.CSS.BackgroundPosition(.values(.percentage(0), .percentage(0)))

    public static let center = W3C.CSS.BackgroundPosition(.center)

    public static let top = W3C.CSS.BackgroundPosition(.top)

    public static let right = W3C.CSS.BackgroundPosition(.right)

    public static let bottom = W3C.CSS.BackgroundPosition(.bottom)

    public static let left = W3C.CSS.BackgroundPosition(.left)

    public static let topLeft = W3C.CSS.BackgroundPosition(.topLeft)

    public static let topRight = W3C.CSS.BackgroundPosition(.topRight)

    public static let bottomLeft = W3C.CSS.BackgroundPosition(.bottomLeft)

    public static let bottomRight = W3C.CSS.BackgroundPosition(.bottomRight)

    public static func percentage(_ x: W3C.CSS.Percentage, _ y: W3C.CSS.Percentage) -> W3C.CSS.BackgroundPosition {
        W3C.CSS.BackgroundPosition.single(.values(.percentage(x), .percentage(y)))
    }

    public static func offsets(
        _ edge1: W3C.CSS.Position.Keyword,
        _ offset1: W3C.CSS.LengthPercentage,
        _ edge2: W3C.CSS.Position.Keyword,
        _ offset2: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.BackgroundPosition {
        W3C.CSS.BackgroundPosition(.offsets(edge1, offset1, edge2, offset2))
    }

    public static func values(_ positions: [W3C.CSS.Position]) -> W3C.CSS.BackgroundPosition {
        W3C.CSS.BackgroundPosition(positions)
    }

    public static func values(_ positions: W3C.CSS.Position...) -> W3C.CSS.BackgroundPosition {
        values(positions)
    }
}
