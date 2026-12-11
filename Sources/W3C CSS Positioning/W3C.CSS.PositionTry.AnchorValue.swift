public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.PositionTry {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum AnchorValue: Hashable, Sendable {

        case anchor(String)

        case calc(String)
    }
}

extension W3C.CSS.PositionTry.AnchorValue: CustomStringConvertible {

    public var rawValue: String {
        description
    }

    public var description: String {
        switch self {
        case .anchor(let edge):
            return "anchor(\(edge))"

        case .calc(let expression):
            return "calc(\(expression))"
        }
    }
}
