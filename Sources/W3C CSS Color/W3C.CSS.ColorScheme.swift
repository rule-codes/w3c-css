public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ColorScheme: Property {

        case normal

        case schemes([ColorSchemeValue], override: Override)

        case global(Global)
    }
}

extension W3C.CSS.ColorScheme {
    public static let property: String = "color-scheme"
}

extension W3C.CSS.ColorSchemeValue {
    public var description: String {
        switch self {
        case .light:
            return "light"

        case .dark:
            return "dark"

        case .custom(let name):
            return name.description
        }
    }
}

extension W3C.CSS.ColorScheme: CustomStringConvertible {
    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .schemes(let schemes, let override):
            let schemeList = W3C.CSS.Serialization.joined(schemes, separator: " ")
            return override == .forbidden ? "only \(schemeList)" : schemeList

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.ColorScheme {

    public static func scheme(_ scheme: W3C.CSS.ColorSchemeValue, override: Override = .allowed) -> W3C.CSS.ColorScheme {
        .schemes([scheme], override: override)
    }

    public static let light: W3C.CSS.ColorScheme = .scheme(.light)

    public static let dark: W3C.CSS.ColorScheme = .scheme(.dark)

}
