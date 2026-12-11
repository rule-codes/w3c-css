public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct TargetText: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.TargetText {
    @inlinable public static var name: String { "target-text" }
}
