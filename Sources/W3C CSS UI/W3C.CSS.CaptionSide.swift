public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum CaptionSide: Property {

        case top

        case bottom

        case global(Global)
    }
}

extension W3C.CSS.CaptionSide {
    public static let property: String = "caption-side"

    public var description: String {
        switch self {
        case .top: return "top"
        case .bottom: return "bottom"
        case .global(let global): return global.description
        }
    }
}
