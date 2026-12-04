public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct FocusVisible: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.FocusVisible {
    public var description: String { ":focus-visible" }
}
