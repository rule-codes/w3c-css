public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BoxSizing: Property {

        case contentBox

        case borderBox

        case global(Global)
    }
}

extension W3C.CSS.BoxSizing {
    public static let property: String = "box-sizing"

    public var description: String {
        switch self {
        case .contentBox:
            return "content-box"

        case .borderBox:
            return "border-box"

        case .global(let global):
            return global.description
        }
    }
}
