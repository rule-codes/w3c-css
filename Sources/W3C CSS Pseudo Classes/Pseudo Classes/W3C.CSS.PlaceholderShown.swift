public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct PlaceholderShown: CSSPseudoClass {
        public init() {}
    }
}

extension W3C.CSS.PlaceholderShown {
    public var description: String { ":placeholder-shown" }
}
