public import W3C_CSS

extension W3C.CSS {
    @frozen public struct GridAreaCoordinates: Sendable, Hashable, CustomStringConvertible {

        public let rowStart: GridLine

        public let columnStart: GridLine

        public let rowEnd: GridLine?

        public let columnEnd: GridLine?

        public init(_ rowStart: some BinaryInteger, _ columnStart: some BinaryInteger) {
            self.rowStart = GridLine(rowStart)
            self.columnStart = GridLine(columnStart)
            self.rowEnd = nil
            self.columnEnd = nil
        }

        public init(_ rowStart: some BinaryInteger, _ columnStart: some BinaryInteger, _ rowEnd: some BinaryInteger, _ columnEnd: some BinaryInteger) {
            self.rowStart = GridLine(rowStart)
            self.columnStart = GridLine(columnStart)
            self.rowEnd = GridLine(rowEnd)
            self.columnEnd = GridLine(columnEnd)
        }

        public init(
            rowStart: GridLine,
            columnStart: GridLine,
            rowEnd: GridLine? = nil,
            columnEnd: GridLine? = nil
        ) {
            self.rowStart = rowStart
            self.columnStart = columnStart
            self.rowEnd = rowEnd
            self.columnEnd = columnEnd
        }
    }
}

extension W3C.CSS.GridAreaCoordinates {
    public var description: String {
        var text = "\(rowStart) / \(columnStart)"
        if rowEnd != nil || columnEnd != nil { text += " / \(rowEnd ?? .auto)" }
        if let columnEnd { text += " / \(columnEnd)" }
        return text
    }
}
