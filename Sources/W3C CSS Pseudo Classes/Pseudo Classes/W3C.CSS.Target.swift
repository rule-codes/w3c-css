public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Target: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.Target {
    public var description: String { ":target" }
}
