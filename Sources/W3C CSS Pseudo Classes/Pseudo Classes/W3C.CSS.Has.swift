public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Has: CSSPseudoClass {
        public let description: String

        public init(_ selector: String) {
            self.description = ":has(\(selector))"
        }
    }
}
