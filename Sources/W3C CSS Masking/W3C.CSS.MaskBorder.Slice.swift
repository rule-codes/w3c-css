public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.MaskBorder {
    public struct Slice: Sendable, Hashable {

        public let top: SliceValue

        public let right: SliceValue?

        public let bottom: SliceValue?

        public let left: SliceValue?

        public let fill: Bool

        public init(_ value: SliceValue, fill: Bool = false) {
            self.top = value
            self.right = nil
            self.bottom = nil
            self.left = nil
            self.fill = fill
        }

        public init(
            _ top: SliceValue,
            _ right: SliceValue,
            _ bottom: SliceValue,
            _ left: SliceValue,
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
