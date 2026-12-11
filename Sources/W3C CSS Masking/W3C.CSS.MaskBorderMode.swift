public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MaskBorderMode: Property {

        case alpha

        case luminance

        case global(Global)
    }
}

extension W3C.CSS.MaskBorderMode {
    public static let property: String = "mask-border-mode"

    public static let `default` = W3C.CSS.MaskBorderMode.alpha

    public var description: String {
        switch self {
        case .alpha:
            return "alpha"

        case .luminance:
            return "luminance"

        case .global(let global):
            return global.description
        }
    }
}
