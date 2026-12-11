public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ColumnRuleWidth: Property, LengthConvertible {

        case thin
        case medium
        case thick

        case length(Length)

        case global(Global)
    }
}

extension W3C.CSS.ColumnRuleWidth {
    public static let property: String = "column-rule-width"
}

extension W3C.CSS.ColumnRuleWidth: CustomStringConvertible {
    public var description: String {
        switch self {
        case .thin:
            return "thin"

        case .medium:
            return "medium"

        case .thick:
            return "thick"

        case .length(let length):
            return length.description

        case .global(let global):
            return global.description
        }
    }
}
