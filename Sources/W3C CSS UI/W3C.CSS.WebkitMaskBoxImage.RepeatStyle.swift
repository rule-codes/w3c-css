public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.WebkitMaskBoxImage {
    public struct RepeatStyle: Sendable, Hashable {

        public let horizontal: Style

        public let vertical: Style?

        public init(_ style: Style) {
            self.horizontal = style
            self.vertical = nil
        }

        public init(_ horizontal: Style, _ vertical: Style) {
            self.horizontal = horizontal
            self.vertical = vertical
        }
    }
}
