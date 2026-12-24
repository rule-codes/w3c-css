public import Text
public import W3C_CSS

extension W3C.CSS.Selector {
    @frozen public struct Error: Swift.Error, Sendable, Hashable {
        public var reason: Reason
        public var position: Text.Position

        public init(_ reason: Reason, at position: Text.Position) {
            self.reason = reason
            self.position = position
        }
    }
}
