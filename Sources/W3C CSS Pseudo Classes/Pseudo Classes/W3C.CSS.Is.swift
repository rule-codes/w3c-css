public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct Is: PseudoClass {
        public let description: String

        public init(_ selectors: String) {
            self.description = ":is(\(selectors))"
        }
    }
}
