public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct NthChild: PseudoClass {
        public let description: String

        public init(_ n: some BinaryInteger) {
            self.description = W3C.CSS.Serialization.function(":nth-child", String(n))
        }

        public init(formula: String) {
            self.description = W3C.CSS.Serialization.function(":nth-child", formula)
        }
    }
}

extension W3C.CSS.NthChild {

    public static let odd = W3C.CSS.NthChild(formula: "odd")

    public static let even = W3C.CSS.NthChild(formula: "even")
}
