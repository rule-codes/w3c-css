public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Where: CSSPseudoClass {
        public let description: String

        public init(_ selectors: String) {
            self.description = ":where(\(selectors))"
        }
    }
}
