public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextSizeAdjust: Property {

        case auto

        case none

        case percentage(Percentage)

        case global(Global)
    }
}

extension W3C.CSS.TextSizeAdjust {
    public static let property: String = "text-size-adjust"
}

extension W3C.CSS.TextSizeAdjust: CustomStringConvertible {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .none:
            return "none"

        case .percentage(let percentage):
            return percentage.description

        case .global(let global):
            return global.description
        }
    }
}
