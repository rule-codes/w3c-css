public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.Padding {
    @frozen public struct NamedSides: Sendable, Hashable {

        public var top: W3C.CSS.LengthPercentage?

        public var right: W3C.CSS.LengthPercentage?

        public var bottom: W3C.CSS.LengthPercentage?

        public var left: W3C.CSS.LengthPercentage?

        public init(
            top: W3C.CSS.LengthPercentage? = nil,
            right: W3C.CSS.LengthPercentage? = nil,
            bottom: W3C.CSS.LengthPercentage? = nil,
            left: W3C.CSS.LengthPercentage? = nil
        ) {
            self.top = top
            self.right = right
            self.bottom = bottom
            self.left = left
        }

        public init(vertical: W3C.CSS.LengthPercentage? = nil, horizontal: W3C.CSS.LengthPercentage? = nil) {
            self.top = vertical
            self.right = horizontal
            self.bottom = vertical
            self.left = horizontal
        }
    }
}
