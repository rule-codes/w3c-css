public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Stylesheet: Sendable, Hashable {
        public var rules: [Rule]

        public init(_ rules: [Rule] = []) {
            self.rules = rules
        }
    }
}

extension W3C.CSS.Stylesheet: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: W3C.CSS.Rule...) {
        self.init(elements)
    }
}

extension W3C.CSS.Stylesheet: CustomStringConvertible {
    public var description: String {
        W3C.CSS.Serialization.joined(rules, separator: "\n")
    }
}
