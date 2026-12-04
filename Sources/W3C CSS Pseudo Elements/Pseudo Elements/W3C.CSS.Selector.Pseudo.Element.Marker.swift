public import W3C
public import W3C_CSS_Selectors
public import W3C_CSS_Shared

extension W3C.CSS.Selector.Pseudo.Element {
    public struct Marker: W3C.CSS.CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.Selector.Pseudo.Element.Marker {
    @inlinable public static var name: String { "marker" }
}
