public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum OffsetAnchor: Property {

        case auto

        case position(Position)

        case global(Global)
    }
}

extension W3C.CSS.OffsetAnchor {
    public static let property: String = "offset-anchor"
}

extension W3C.CSS.OffsetAnchor: W3C.CSS.LengthPercentageConvertible {
    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.OffsetAnchor {
        .position(.init(value))
    }
}

extension W3C.CSS.OffsetAnchor: CustomStringConvertible {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .position(let position):
            return position.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.OffsetAnchor {

    public static let center: W3C.CSS.OffsetAnchor = .position(.center)

    public static let top: W3C.CSS.OffsetAnchor = .position(.top)

    public static let right: W3C.CSS.OffsetAnchor = .position(.right)

    public static let bottom: W3C.CSS.OffsetAnchor = .position(.bottom)

    public static let left: W3C.CSS.OffsetAnchor = .position(.left)

    public static let topLeft: W3C.CSS.OffsetAnchor = .position(.topLeft)

    public static let topRight: W3C.CSS.OffsetAnchor = .position(.topRight)

    public static let bottomLeft: W3C.CSS.OffsetAnchor = .position(.bottomLeft)

    public static let bottomRight: W3C.CSS.OffsetAnchor = .position(.bottomRight)
}
