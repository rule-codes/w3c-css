public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MaskType: Property {

        case luminance

        case alpha

        case global(Global)
    }
}

extension W3C.CSS.MaskType {
    public static let property: String = "mask-type"
}

extension W3C.CSS.MaskType: CustomStringConvertible {

    public var description: String {
        switch self {
        case .luminance:
            return "luminance"

        case .alpha:
            return "alpha"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MaskType {

    public static let `default` = W3C.CSS.MaskType.luminance
}
