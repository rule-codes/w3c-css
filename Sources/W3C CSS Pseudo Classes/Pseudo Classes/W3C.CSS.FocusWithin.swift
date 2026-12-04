public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct FocusWithin: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.FocusWithin {
    public var description: String { ":focus-within" }
}
