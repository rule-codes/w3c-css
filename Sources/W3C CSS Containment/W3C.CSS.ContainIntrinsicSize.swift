public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ContainIntrinsicSize: Property, GlobalConvertible, LengthConvertible {

        case none

        case length(Length)

        case widthHeight(Length, Length)

        case auto(Length)

        case autoNone

        case autoWidthHeight(ContainIntrinsicWidth, ContainIntrinsicHeight)

        case global(Global)
    }
}

extension W3C.CSS.ContainIntrinsicSize {
    public static let property: String = "contain-intrinsic-size"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .length(let length):
            return length.description

        case .widthHeight(let width, let height):
            return "\(width.description) \(height.description)"

        case .auto(let length):
            return "auto \(length.description)"

        case .autoNone:
            return "auto none"

        case .autoWidthHeight(let width, let height):
            return "\(width.description) \(height.description)"

        case .global(let value):
            return value.description
        }
    }
}

extension W3C.CSS.ContainIntrinsicSize {

    public static func auto(width: W3C.CSS.ContainIntrinsicWidth, height: W3C.CSS.ContainIntrinsicHeight) -> Self {
        .autoWidthHeight(width, height)
    }

    public static func size(width: W3C.CSS.Length, height: W3C.CSS.Length) -> Self {
        .widthHeight(width, height)
    }
}
