public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum PerspectiveOrigin: Property {

        case position(Position)

        case global(Global)
    }
}

extension W3C.CSS.PerspectiveOrigin {
    public static let property: String = "perspective-origin"
}

extension W3C.CSS.PerspectiveOrigin: CustomStringConvertible {

    public var description: String {
        switch self {
        case .position(let position):
            return position.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.PerspectiveOrigin {

    public static func horizontal(_ x: W3C.CSS.LengthPercentage) -> W3C.CSS.PerspectiveOrigin {
        .position(.value(x))
    }

    public static func horizontal(_ keyword: W3C.CSS.Position.Keyword) -> W3C.CSS.PerspectiveOrigin {
        .position(.keyword(keyword))
    }

    public static func at(_ x: W3C.CSS.LengthPercentage, _ y: W3C.CSS.LengthPercentage) -> W3C.CSS.PerspectiveOrigin {
        .position(.values(x, y))
    }

    public static let center: W3C.CSS.PerspectiveOrigin = .position(.center)

    public static let top: W3C.CSS.PerspectiveOrigin = .position(.top)

    public static let right: W3C.CSS.PerspectiveOrigin = .position(.right)

    public static let bottom: W3C.CSS.PerspectiveOrigin = .position(.bottom)

    public static let left: W3C.CSS.PerspectiveOrigin = .position(.left)

    public static let topLeft: W3C.CSS.PerspectiveOrigin = .position(.topLeft)

    public static let topRight: W3C.CSS.PerspectiveOrigin = .position(.topRight)

    public static let bottomLeft: W3C.CSS.PerspectiveOrigin = .position(.bottomLeft)

    public static let bottomRight: W3C.CSS.PerspectiveOrigin = .position(.bottomRight)
}
