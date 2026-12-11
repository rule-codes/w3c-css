public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Dir: PseudoClass {
        public let description: String

        public init(_ direction: Direction) {
            self.description = ":dir(\(direction.rawValue))"
        }
    }
}

extension W3C.CSS.Dir {
}
