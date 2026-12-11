public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Appearance: Property {

        case none

        case auto

        case menulistButton

        case textfield

        case compat(CompatAuto)

        case global(Global)
    }
}

extension W3C.CSS.Appearance {
    public static let property: String = "appearance"
}

extension W3C.CSS.Appearance: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .auto:
            return "auto"

        case .menulistButton:
            return "menulist-button"

        case .textfield:
            return "textfield"

        case .compat(let compatAuto):
            return compatAuto.rawValue

        case .global(let global):
            return global.description
        }
    }
}
