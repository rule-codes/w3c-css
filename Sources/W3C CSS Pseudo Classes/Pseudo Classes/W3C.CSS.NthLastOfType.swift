public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct NthLastOfType: PseudoClass {
        public let description: String

        public init(_ n: some BinaryInteger) {
            self.description = W3C.CSS.Serialization.function(":nth-last-of-type", String(n))
        }

        public init(formula: String) {
            self.description = W3C.CSS.Serialization.function(":nth-last-of-type", formula)
        }
    }
}

extension W3C.CSS.NthLastOfType {

    public static let odd = W3C.CSS.NthLastOfType(formula: "odd")

    public static let even = W3C.CSS.NthLastOfType(formula: "even")
}
