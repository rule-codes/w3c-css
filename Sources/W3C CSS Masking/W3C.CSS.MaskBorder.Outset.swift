public import W3C_CSS
import W3C_CSS_Images
public import W3C_CSS_Values

extension W3C.CSS.MaskBorder {
    @frozen public struct Outset: Sendable, Hashable, W3C.CSS.LengthConvertible {

        public let top: Value

        public let right: Value?

        public let bottom: Value?

        public let left: Value?

        public init(_ value: Value) {
            self.top = value
            self.right = nil
            self.bottom = nil
            self.left = nil
        }

        public init(
            _ top: Value,
            _ right: Value,
            _ bottom: Value,
            _ left: Value
        ) {
            self.top = top
            self.right = right
            self.bottom = bottom
            self.left = left
        }
    }
}

extension W3C.CSS.MaskBorder.Outset {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.MaskBorder.Outset {
        .init(.length(length))
    }

    public static func number(_ number: W3C.CSS.Number) -> W3C.CSS.MaskBorder.Outset {
        return W3C.CSS.MaskBorder.Outset(.number(number))
    }
}
