public import W3C_CSS

extension W3C.CSS.Anchor {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Side: Sendable, Hashable {
        case inside
        case outside
        case top
        case left
        case right
        case bottom
        case start
        case end
        case selfStart
        case selfEnd
        case center
        case percentage(W3C.CSS.Percentage)
    }
}

extension W3C.CSS.Anchor.Side: CustomStringConvertible {
    public var description: String {
        switch self {
        case .inside: "inside"
        case .outside: "outside"
        case .top: "top"
        case .left: "left"
        case .right: "right"
        case .bottom: "bottom"
        case .start: "start"
        case .end: "end"
        case .selfStart: "self-start"
        case .selfEnd: "self-end"
        case .center: "center"
        case .percentage(let percentage): percentage.description
        }
    }
}
