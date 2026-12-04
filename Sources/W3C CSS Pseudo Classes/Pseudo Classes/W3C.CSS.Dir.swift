public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Dir: CSSPseudoClass {
        public let description: String

        public init(_ direction: Direction) {
            self.description = ":dir(\(direction.rawValue))"
        }
    }
}

extension W3C.CSS.Dir {
}
