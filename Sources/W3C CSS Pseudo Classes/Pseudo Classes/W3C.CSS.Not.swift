public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Not: PseudoClass {
        public let description: String

        public init(_ selector: String) {
            self.description = ":not(\(selector))"
        }
    }
}
