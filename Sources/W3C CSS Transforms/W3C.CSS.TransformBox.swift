public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TransformBox: Property {

        case contentBox

        case borderBox

        case fillBox

        case strokeBox

        case viewBox

        case global(Global)
    }
}

extension W3C.CSS.TransformBox {
    public static let property: String = "transform-box"
}

extension W3C.CSS.TransformBox: CustomStringConvertible {

    public var description: String {
        switch self {
        case .contentBox:
            return "content-box"

        case .borderBox:
            return "border-box"

        case .fillBox:
            return "fill-box"

        case .strokeBox:
            return "stroke-box"

        case .viewBox:
            return "view-box"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TransformBox {

    public static let defaultValue: W3C.CSS.TransformBox = .viewBox

    public static func content() -> W3C.CSS.TransformBox {
        .contentBox
    }

    public static func border() -> W3C.CSS.TransformBox {
        .borderBox
    }

    public static func svgBoundingBox() -> W3C.CSS.TransformBox {
        .fillBox
    }

    public static func svgViewport() -> W3C.CSS.TransformBox {
        .viewBox
    }
}
