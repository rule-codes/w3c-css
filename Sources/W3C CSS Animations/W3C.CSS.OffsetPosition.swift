public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum OffsetPosition: Property {

        case normal

        case auto

        case position(Position)

        case global(Global)

        public init(_ position: Position) {
            self = .position(position)
        }
    }
}

extension W3C.CSS.OffsetPosition {
    public static let property: String = "offset-position"
}

extension W3C.CSS.OffsetPosition: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .auto:
            return "auto"

        case .position(let position):
            return position.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.OffsetPosition {

    public static let center = W3C.CSS.OffsetPosition(.center)

    public static let top = W3C.CSS.OffsetPosition(.top)

    public static let right = W3C.CSS.OffsetPosition(.right)

    public static let bottom = W3C.CSS.OffsetPosition(.bottom)

    public static let left = W3C.CSS.OffsetPosition(.left)

    public static let topLeft = W3C.CSS.OffsetPosition(.topLeft)

    public static let topRight = W3C.CSS.OffsetPosition(.topRight)

    public static let bottomLeft = W3C.CSS.OffsetPosition(.bottomLeft)

    public static let bottomRight = W3C.CSS.OffsetPosition(.bottomRight)

    public static func offsets(
        _ edge1: W3C.CSS.Position.Keyword,
        _ offset1: W3C.CSS.LengthPercentage,
        _ edge2: W3C.CSS.Position.Keyword,
        _ offset2: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.OffsetPosition {
        W3C.CSS.OffsetPosition(.offsets(edge1, offset1, edge2, offset2))
    }

    public static func offset(
        _ edge: W3C.CSS.Position.Keyword,
        _ offset: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.OffsetPosition {
        W3C.CSS.OffsetPosition(.keywordValue(edge, offset))
    }
}

extension W3C.CSS.OffsetPosition: W3C.CSS.LengthPercentageConvertible {
    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.OffsetPosition {
        .position(.init(value))
    }
}
