public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct NthOfType: PseudoClass {
        public let description: String

        public init(_ n: some BinaryInteger) {
            self.description = W3C.CSS.Serialization.function(":nth-of-type", String(n))
        }

        public init(formula: String) {
            self.description = W3C.CSS.Serialization.function(":nth-of-type", formula)
        }
    }
}

extension W3C.CSS.NthOfType {

    public static let odd = W3C.CSS.NthOfType(formula: "odd")

    public static let even = W3C.CSS.NthOfType(formula: "even")
}
