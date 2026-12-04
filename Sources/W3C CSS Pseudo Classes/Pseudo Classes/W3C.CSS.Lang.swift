public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct Lang: CSSPseudoClass {
        public let description: String

        public init(_ languageCode: String) {
            self.description = ":lang(\(languageCode))"
        }
    }
}
