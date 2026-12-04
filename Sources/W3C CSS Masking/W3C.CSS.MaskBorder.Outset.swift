public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.MaskBorder {
    public struct Outset: Sendable, Hashable, W3C.CSS.LengthConvertible {

        public let top: OutsetValue

        public let right: OutsetValue?

        public let bottom: OutsetValue?

        public let left: OutsetValue?

        public init(_ value: OutsetValue) {
            self.top = value
            self.right = nil
            self.bottom = nil
            self.left = nil
        }

        public init(
            _ top: OutsetValue,
            _ right: OutsetValue,
            _ bottom: OutsetValue,
            _ left: OutsetValue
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
