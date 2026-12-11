public import W3C_CSS

extension W3C.CSS.BasicShape {
    @frozen public struct PolygonPoint: Sendable, Hashable {

        public let x: W3C.CSS.LengthPercentage

        public let y: W3C.CSS.LengthPercentage

        public init(_ x: W3C.CSS.LengthPercentage, _ y: W3C.CSS.LengthPercentage) {
            self.x = x
            self.y = y
        }
    }
}
