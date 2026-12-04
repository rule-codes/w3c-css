public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.PositionTry {
    public enum AnchorValue: Hashable, Sendable {

        case anchor(String)

        case calc(String)
    }
}

extension W3C.CSS.PositionTry.AnchorValue {

    public var rawValue: String {
        switch self {
        case .anchor(let edge):
            return "anchor(\(edge))"

        case .calc(let expression):
            return "calc(\(expression))"
        }
    }
}
