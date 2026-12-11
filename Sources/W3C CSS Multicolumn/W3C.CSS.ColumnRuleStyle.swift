public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum ColumnRuleStyle: Property, LineStyleConvertible {

        case lineStyle(LineStyle)

        case global(Global)
    }
}

extension W3C.CSS.ColumnRuleStyle {
    public static let property: String = "column-rule-style"

    public static func rule(_ style: W3C.CSS.LineStyle) -> W3C.CSS.ColumnRuleStyle {
        return .lineStyle(style)
    }

    public var description: String {
        switch self {
        case .lineStyle(let lineStyle):
            return lineStyle.description

        case .global(let global):
            return global.description
        }
    }
}
