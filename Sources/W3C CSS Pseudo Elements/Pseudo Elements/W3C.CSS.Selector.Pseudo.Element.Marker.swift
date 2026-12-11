public import W3C
public import W3C_CSS
public import W3C_CSS_Selectors

extension W3C.CSS.Selector.Pseudo.Element {
    @frozen public struct Marker: W3C.CSS.PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.Selector.Pseudo.Element.Marker {
    @inlinable public static var name: String { "marker" }
}
