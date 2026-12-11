public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.BorderWidth {
    @frozen public struct Values: Sendable, Hashable, CustomStringConvertible {

        public let top: Width

        public let right: Width

        public let bottom: Width

        public let left: Width

        @usableFromInline let pattern: Pattern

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

extension W3C.CSS.BorderWidth.Values {

    @usableFromInline enum Pattern: Sendable, Hashable {
        case all
        case verticalHorizontal
        case topHorizontalBottom
        case fourSides
    }
}

extension W3C.CSS.BorderWidth.Values {

    public var description: String {
        switch pattern {
        case .all:
            return top.description

        case .verticalHorizontal:
            return "\(top.description) \(right.description)"

        case .topHorizontalBottom:
            return "\(top.description) \(right.description) \(bottom.description)"

        case .fourSides:
            return
                "\(top.description) \(right.description) \(bottom.description) \(left.description)"
        }
    }
}
