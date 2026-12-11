public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextBoxEdge: Property {

        case auto

        case edge(W3C.CSS.TextEdge.Value)

        case edgePair(W3C.CSS.TextEdge.OverValue, W3C.CSS.TextEdge.UnderValue)

        case global(Global)

        public init(_ textEdge: W3C.CSS.TextEdge) {
            switch textEdge {
            case .single(let value):
                self = .edge(value)

            case .pair(let overValue, let underValue):
                self = .edgePair(overValue, underValue)
            }
        }
    }
}

extension W3C.CSS.TextBoxEdge {
    public static let property: String = "text-box-edge"

    public static let text = W3C.CSS.TextBoxEdge.edge(.text)

    public static let ideographic = W3C.CSS.TextBoxEdge.edge(.ideographic)

    public static let ideographicInk = W3C.CSS.TextBoxEdge.edge(.ideographicInk)

    public static let capAlphabetic = W3C.CSS.TextBoxEdge.edgePair(.cap, .alphabetic)

    public static let exAlphabetic = W3C.CSS.TextBoxEdge.edgePair(.ex, .alphabetic)

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .edge(let value):
            return value.rawValue

        case .edgePair(let overValue, let underValue):
            return "\(overValue.rawValue) \(underValue.rawValue)"

        case .global(let global):
            return global.description
        }
    }
}
