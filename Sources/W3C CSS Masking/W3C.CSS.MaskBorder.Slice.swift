public import W3C_CSS
import W3C_CSS_Images
public import W3C_CSS_Values

extension W3C.CSS.MaskBorder {
    @frozen public struct Slice: Sendable, Hashable {

        public let top: Value

        public let right: Value?

        public let bottom: Value?

        public let left: Value?

        public let fill: Bool

        public init(_ value: Value, fill: Bool = false) {
            self.top = value
            self.right = nil
            self.bottom = nil
            self.left = nil
            self.fill = fill
        }

        public init(
            _ top: Value,
            _ right: Value,
            _ bottom: Value,
            _ left: Value,
            fill: Bool = false
        ) {
            self.top = top
            self.right = right
            self.bottom = bottom
            self.left = left
            self.fill = fill
        }
    }
}

extension W3C.CSS.MaskBorder.Slice {

    public static func slice(_ value: Double) -> W3C.CSS.MaskBorder.Slice {
        return W3C.CSS.MaskBorder.Slice(.number(.init(value)))
    }

    public static func percentage(_ value: W3C.CSS.Percentage) -> W3C.CSS.MaskBorder.Slice {
        return W3C.CSS.MaskBorder.Slice(.percentage(value))
    }
}
