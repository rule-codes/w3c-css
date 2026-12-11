public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontPalette: Property {

        case normal

        case light

        case dark

        case custom(String)

        case global(Global)
    }
}

extension W3C.CSS.FontPalette {
    public static let property: String = "font-palette"

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .light:
            return "light"

        case .dark:
            return "dark"

        case .custom(let identifier):
            return identifier

        case .global(let value):
            return value.description
        }
    }
}
