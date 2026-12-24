public import W3C_CSS

extension W3C.CSS.Selector {
    @frozen public struct Specificity: Sendable, Hashable {
        public var ids: Int
        public var classes: Int
        public var types: Int

        public init(ids: Int = 0, classes: Int = 0, types: Int = 0) {
            self.ids = ids
            self.classes = classes
            self.types = types
        }
    }
}

extension W3C.CSS.Selector.Specificity: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        (lhs.ids, lhs.classes, lhs.types) < (rhs.ids, rhs.classes, rhs.types)
    }
}

extension W3C.CSS.Selector.Specificity {
    public static let zero = Self()

    public static func + (lhs: Self, rhs: Self) -> Self {
        Self(ids: lhs.ids + rhs.ids, classes: lhs.classes + rhs.classes, types: lhs.types + rhs.types)
    }
}
