public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MozForceBrokenImageIcon: Property {

        case off

        case on

        case global(Global)
    }
}

extension W3C.CSS.MozForceBrokenImageIcon {
    public static let property: String = "-moz-force-broken-image-icon"

    public var description: String {
        switch self {
        case .off:
            return "0"

        case .on:
            return "1"

        case .global(let global):
            return global.description
        }
    }
}
