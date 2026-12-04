public import W3C_CSS_Shared

extension W3C.CSS.FontFeatureSettings {
    /// One feature: its four-letter tag and, when given, its value.
    public struct Feature: Sendable, Hashable {
        public let tag: String
        public let value: W3C.CSS.FeatureValue?

        public init(_ tag: String, _ value: W3C.CSS.FeatureValue? = nil) {
            self.tag = tag
            self.value = value
        }
    }
}
