public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Lang: PseudoClass {
        public let description: String

        public init(_ languageCode: String) {
            self.description = ":lang(\(languageCode))"
        }
    }
}
