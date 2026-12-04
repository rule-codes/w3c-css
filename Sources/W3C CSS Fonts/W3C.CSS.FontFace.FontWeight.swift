public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.FontFace {
    public enum FontWeight: CustomStringConvertible, Hashable, Sendable {

        case value(Int)

        case range(Int, Int)

        case normal

        case bold
    }
}

extension W3C.CSS.FontFace.FontWeight {
    public var description: String {
        switch self {
        case .value(let value):
            return String(value)

        case .range(let min, let max):
            return "\(min) \(max)"

        case .normal:
            return "normal"

        case .bold:
            return "bold"
        }
    }
}
