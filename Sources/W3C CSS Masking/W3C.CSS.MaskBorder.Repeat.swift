import W3C_CSS_Images
public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS.MaskBorder {
    public struct Repeat: Sendable, Hashable {

        public let horizontal: Value

        public let vertical: Value?

        public init(_ value: Value) {
            self.horizontal = value
            self.vertical = nil
        }

        public init(_ horizontal: Value, _ vertical: Value) {
            self.horizontal = horizontal
            self.vertical = vertical
        }
    }
}
