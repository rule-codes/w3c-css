extension W3C.CSS {
    public struct ClipShape: Sendable, Hashable, CustomStringConvertible {
        public let description: String

        package init(_ description: String) {
            self.description = description
        }
    }
}
