public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.BorderWidth {
    public struct Values: Sendable, Hashable, CustomStringConvertible {

        public let top: Width

        public let right: Width

        public let bottom: Width

        public let left: Width

        private let pattern: Pattern

        public init(_ width: Width) {
            self.top = width
            self.right = width
            self.bottom = width
            self.left = width
            self.pattern = .all
        }

        public init(vertical: Width, horizontal: Width) {
            self.top = vertical
            self.right = horizontal
            self.bottom = vertical
            self.left = horizontal
            self.pattern = .verticalHorizontal
        }

        public init(top: Width, horizontal: Width, bottom: Width) {
            self.top = top
            self.right = horizontal
            self.bottom = bottom
            self.left = horizontal
            self.pattern = .topHorizontalBottom
        }

        public init(_ top: Width, _ right: Width, _ bottom: Width, _ left: Width) {
            self.top = top
            self.right = right
            self.bottom = bottom
            self.left = left
            self.pattern = .fourSides
        }
    }
}
