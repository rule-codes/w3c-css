public import W3C_CSS
import W3C_CSS_Images
public import W3C_CSS_Values

extension W3C.CSS.MaskBorder {
    @frozen public struct Width: Sendable, Hashable, W3C.CSS.LengthPercentageConvertible {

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

extension W3C.CSS.MaskBorder.Width {
    public static func lengthPercentage(
        _ value: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.MaskBorder.Width {
        .init(.lengthPercentage(value))
    }

    public static func number(_ number: W3C.CSS.Number) -> W3C.CSS.MaskBorder.Width {
        return W3C.CSS.MaskBorder.Width(.number(number))
    }

    public static let auto = W3C.CSS.MaskBorder.Width(.auto)
}
