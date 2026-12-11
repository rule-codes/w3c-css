public import W3C
public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.Gradient {
    // UNFROZEN: a record of parts; later CSS levels add parts
    public struct RadialOptions: Sendable, Hashable {

        public let shape: Shape?

        public let size: Size?

        public let position: W3C.CSS.Position?

        public init(shape: Shape? = nil, size: Size? = nil, at position: W3C.CSS.Position? = nil) {
            self.shape = shape
            self.size = size
            self.position = position
        }
    }
}
