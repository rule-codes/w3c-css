public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct TargetWithin: PseudoClass {
        public init() {}
    }
}

extension W3C.CSS.TargetWithin {
    public var description: String { ":target-within" }
}
