public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ColumnRuleColor: Property, ColorConvertible, GlobalConvertible {

        case color(W3C.CSS.Color)

        case global(Global)
    }
}

extension W3C.CSS.ColumnRuleColor {
    public static let property: String = "column-rule-color"

    public static func rule(_ color: W3C.CSS.Color) -> W3C.CSS.ColumnRuleColor {
        return .color(color)
    }

    public var description: String {
        switch self {
        case .color(let color):
            return color.description

        case .global(let global):
            return global.description
        }
    }
}
