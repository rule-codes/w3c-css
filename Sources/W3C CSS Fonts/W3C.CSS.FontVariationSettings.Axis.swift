public import W3C_CSS_Shared

extension W3C.CSS.FontVariationSettings {
    /// One variation axis: its four-letter tag and its value.
    public struct Axis: Sendable, Hashable {
        public let tag: String
        public let value: Double

        public init(_ tag: String, _ value: Double) {
            self.tag = tag
            self.value = value
        }
    }
}
