public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Checked: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Checked {
    public var description: String { ":checked" }
}
