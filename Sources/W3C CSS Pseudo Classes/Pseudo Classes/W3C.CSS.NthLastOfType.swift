public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct NthLastOfType: PseudoClass {
        public let description: String

        public init(_ n: some BinaryInteger) {
            self.description = ":nth-last-of-type(\(n))"
        }

        public init(formula: String) {
            self.description = ":nth-last-of-type(\(formula))"
        }
    }
}

extension W3C.CSS.NthLastOfType {

    public static let odd = W3C.CSS.NthLastOfType(formula: "odd")

    public static let even = W3C.CSS.NthLastOfType(formula: "even")
}
