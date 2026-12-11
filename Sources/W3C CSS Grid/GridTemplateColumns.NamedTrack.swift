public import W3C_CSS

extension W3C.CSS.GridTemplateColumns {
    @frozen public struct NamedTrack: Sendable, Hashable {

        public let before: String?

        public let size: W3C.CSS.GridTrackSize

        public let after: String?

        public init(before: String? = nil, size: W3C.CSS.GridTrackSize, after: String? = nil) {
            self.before = before
            self.size = size
            self.after = after
        }
    }
}
