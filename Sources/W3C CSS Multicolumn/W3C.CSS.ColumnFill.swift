public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ColumnFill: Property {

        case auto

        case balance

        case balanceAll

        case global(Global)
    }
}

extension W3C.CSS.ColumnFill {
    public static let property: String = "column-fill"
}

extension W3C.CSS.ColumnFill: CustomStringConvertible {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .balance:
            return "balance"

        case .balanceAll:
            return "balance-all"

        case .global(let global):
            return global.description
        }
    }
}
