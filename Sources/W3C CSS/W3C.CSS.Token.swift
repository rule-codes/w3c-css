public import Text

extension W3C.CSS {
    @frozen public struct Token: Sendable, Hashable {
        public var kind: Kind
        public var position: Text.Position
        public var end: Text.Position

        public init(_ kind: Kind, position: Text.Position, end: Text.Position) {
            self.kind = kind
            self.position = position
            self.end = end
        }
    }
}
