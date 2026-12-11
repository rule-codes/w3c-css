public import W3C
public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.Gradient {
    @frozen public struct ColorStop: Sendable, Hashable {

        public let color: W3C.CSS.Color

        public let position: W3C.CSS.LengthPercentage?

        public init(_ color: W3C.CSS.Color, at position: W3C.CSS.LengthPercentage? = nil) {
            self.color = color
            self.position = position
        }
    }
}
