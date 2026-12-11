public import W3C_CSS

extension W3C.CSS.GridTemplate {
    @frozen public struct AreaRow: Sendable, Hashable {

        public let area: String

        public let lineNamesBefore: [String]?

        public let size: W3C.CSS.GridTrackSize?

        public let lineNamesAfter: [String]?

        public init(_ area: String) {
            self.area = area
            self.lineNamesBefore = nil
            self.size = nil
            self.lineNamesAfter = nil
        }

        public init(_ area: String, size: W3C.CSS.GridTrackSize) {
            self.area = area
            self.lineNamesBefore = nil
            self.size = size
            self.lineNamesAfter = nil
        }

        public init(
            _ area: String,
            lineNamesBefore: [String]? = nil,
            lineNamesAfter: [String]? = nil,
            size: W3C.CSS.GridTrackSize? = nil
        ) {
            self.area = area
            self.lineNamesBefore = lineNamesBefore
            self.size = size
            self.lineNamesAfter = lineNamesAfter
        }
    }
}
