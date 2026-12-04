public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.WebkitMaskBoxImage {
    public struct EdgeOffset: Sendable, Hashable {

        public let top: OffsetValue

        public let right: OffsetValue?

        public let bottom: OffsetValue?

        public let left: OffsetValue?

        public init(_ value: OffsetValue) {
            self.top = value
            self.right = nil
            self.bottom = nil
            self.left = nil
        }

        public init(
            _ top: OffsetValue,
            _ right: OffsetValue,
            _ bottom: OffsetValue,
            _ left: OffsetValue
        ) {
            self.top = top
            self.right = right
            self.bottom = bottom
            self.left = left
        }
    }
}
