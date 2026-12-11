public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderColor: Property, ColorConvertible {

        case all(W3C.CSS.Color)

        case verticalHorizontal(W3C.CSS.Color, W3C.CSS.Color)

        case topHorizontalBottom(W3C.CSS.Color, W3C.CSS.Color, W3C.CSS.Color)

        case topRightBottomLeft(
            W3C.CSS.Color,
            W3C.CSS.Color,
            W3C.CSS.Color,
            W3C.CSS.Color
        )

        case global(Global)

        public init(_ color: W3C.CSS.Color) {
            self = .all(color)
        }

        public init(_ vertical: W3C.CSS.Color, _ horizontal: W3C.CSS.Color) {
            self = .verticalHorizontal(vertical, horizontal)
        }

        public init(
            _ top: W3C.CSS.Color,
            _ horizontal: W3C.CSS.Color,
            _ bottom: W3C.CSS.Color
        ) {
            self = .topHorizontalBottom(top, horizontal, bottom)
        }

        public init(
            _ top: W3C.CSS.Color,
            _ right: W3C.CSS.Color,
            _ bottom: W3C.CSS.Color,
            _ left: W3C.CSS.Color
        ) {
            self = .topRightBottomLeft(top, right, bottom, left)
        }
    }
}

extension W3C.CSS.BorderColor {
    public static let property: String = "border-color"
}

extension W3C.CSS.BorderColor: CustomStringConvertible {

    public var description: String {
        switch self {
        case .all(let color):
            return color.description

        case .verticalHorizontal(let vertical, let horizontal):
            return "\(vertical.description) \(horizontal.description)"

        case .topHorizontalBottom(let top, let horizontal, let bottom):
            return "\(top.description) \(horizontal.description) \(bottom.description)"

        case .topRightBottomLeft(let top, let right, let bottom, let left):
            return
                "\(top.description) \(right.description) \(bottom.description) \(left.description)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderColor {

    public static func color(_ color: W3C.CSS.Color) -> Self {
        .all(color)
    }
}
