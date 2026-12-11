public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a record of parts; later CSS levels add parts
    public struct PolygonShape: Sendable, Hashable {

        public var points: [Point]

        public init(points: [Point]) {
            self.points = points
        }
    }
}
