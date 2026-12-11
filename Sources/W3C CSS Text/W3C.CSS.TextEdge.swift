public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public enum TextEdge: Sendable, Hashable {

        case single(Value)

        case pair(OverValue, UnderValue)
    }
}

extension W3C.CSS.TextEdge {
}

extension W3C.CSS.TextEdge {

    public static let text = W3C.CSS.TextEdge.single(.text)

    public static let ideographic = W3C.CSS.TextEdge.single(.ideographic)

    public static let ideographicInk = W3C.CSS.TextEdge.single(.ideographicInk)

    public static let capAlphabetic = W3C.CSS.TextEdge.pair(.cap, .alphabetic)

    public static let exAlphabetic = W3C.CSS.TextEdge.pair(.ex, .alphabetic)
}

extension W3C.CSS.TextEdge: CustomStringConvertible {

    public var description: String {
        switch self {
        case .single(let value):
            return value.rawValue

        case .pair(let overValue, let underValue):
            return "\(overValue.rawValue) \(underValue.rawValue)"
        }
    }
}
