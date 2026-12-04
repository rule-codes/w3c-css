public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.Keyframes {
    public enum KeyframeSelector: Sendable, Hashable {

        case from

        case to

        case percentage(Int)

        case timelineRange(String, Int)
    }
}

extension W3C.CSS.Keyframes.KeyframeSelector {
    public var rawValue: String {
        switch self {
        case .from:
            return "from"

        case .to:
            return "to"

        case .percentage(let value):
            return "\(value)%"

        case .timelineRange(let name, let value):
            return "\(W3C.CSSOM.Ident(name)) \(value)%"
        }
    }
}
