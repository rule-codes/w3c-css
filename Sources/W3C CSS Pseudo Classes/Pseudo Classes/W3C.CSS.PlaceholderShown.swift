public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct PlaceholderShown: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.PlaceholderShown {
    public var description: String { ":placeholder-shown" }
}
