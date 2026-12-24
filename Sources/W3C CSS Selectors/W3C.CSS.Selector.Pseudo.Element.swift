public import W3C_CSS

extension W3C.CSS.Selector.Pseudo {
    @frozen public struct Element: Sendable, Hashable {
        public var name: String
        public var argument: String?

        public init(_ name: String, _ argument: String? = nil) {
            self.name = name
            self.argument = argument
        }
    }
}

extension W3C.CSS.Selector.Pseudo.Element: CustomStringConvertible {
    public var description: String {
        let written = W3C.CSSOM.Ident(name).description
        guard let argument else { return "::" + written }
        return "::" + written + "(" + argument + ")"
    }
}
