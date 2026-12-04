public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.MaskBorder {
    public struct Repeat: Sendable, Hashable {

        public let horizontal: RepeatValue

        public let vertical: RepeatValue?

        public init(_ value: RepeatValue) {
            self.horizontal = value
            self.vertical = nil
        }

        public init(_ horizontal: RepeatValue, _ vertical: RepeatValue) {
            self.horizontal = horizontal
            self.vertical = vertical
        }
    }
}
