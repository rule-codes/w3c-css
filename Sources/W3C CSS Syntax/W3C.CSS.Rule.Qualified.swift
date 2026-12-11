public import W3C_CSS

extension W3C.CSS.Rule {
    @frozen public struct Qualified: Sendable, Hashable {
        public var prelude: String
        public var declarations: [W3C.CSS.Declaration]

        public init(_ prelude: String, _ declarations: [W3C.CSS.Declaration]) {
            self.prelude = prelude
            self.declarations = declarations
        }
    }
}

extension W3C.CSS.Rule.Qualified: CustomStringConvertible {
    public var description: String {
        prelude + " {" + String(block: declarations) + " }"
    }
}
