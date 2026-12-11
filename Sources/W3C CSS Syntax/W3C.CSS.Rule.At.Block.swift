public import W3C_CSS

extension W3C.CSS.Rule.At {
    @frozen public enum Block: Sendable, Hashable {
        case rules([W3C.CSS.Rule])
        case declarations([W3C.CSS.Declaration])
    }
}
