public import W3C_CSS
import W3C_CSS_Syntax

extension W3C.CSS.CounterStyle {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Range: CustomStringConvertible, Hashable, Sendable {

        case specific(min: Int, max: Int)

        case auto

        case infinite
    }
}

extension W3C.CSS.CounterStyle.Range {
    public var description: String {
        switch self {
        case .specific(let min, let max):
            return "\(min) \(max)"

        case .auto:
            return "auto"

        case .infinite:
            return "infinite infinite"
        }
    }

    public var rawValue: String {
        description
    }
}
