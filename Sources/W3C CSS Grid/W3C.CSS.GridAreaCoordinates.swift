public import W3C_CSS_Shared

extension W3C.CSS {
    public struct GridAreaCoordinates: Sendable, Hashable, CustomStringConvertible {

        public let rowStart: GridLine

        public let columnStart: GridLine

        public let rowEnd: GridLine?

        public let columnEnd: GridLine?

        public init(_ rowStart: Int, _ columnStart: Int) {
            self.rowStart = GridLine(rowStart)
            self.columnStart = GridLine(columnStart)
            self.rowEnd = nil
            self.columnEnd = nil
        }

        public init(_ rowStart: Int, _ columnStart: Int, _ rowEnd: Int, _ columnEnd: Int) {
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
        guard let rowEnd, let columnEnd else {
            return "\(rowStart) / \(columnStart)"
        }
        return "\(rowStart) / \(columnStart) / \(rowEnd) / \(columnEnd)"
    }
}
