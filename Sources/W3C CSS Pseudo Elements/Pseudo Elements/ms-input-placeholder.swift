public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct MsInputPlaceholder: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.MsInputPlaceholder {
    @inlinable public static var name: String { "-ms-input-placeholder" }
}
