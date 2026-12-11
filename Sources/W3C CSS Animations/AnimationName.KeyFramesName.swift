public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.AnimationName {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum KeyFramesName: Sendable, Hashable, CustomStringConvertible {
        case customIdent(W3C.CSSOM.Ident)
        case string(W3C.CSSOM.String)

        public init(_ string: String) {
            self = .customIdent(.init(string))
        }
    }
}
