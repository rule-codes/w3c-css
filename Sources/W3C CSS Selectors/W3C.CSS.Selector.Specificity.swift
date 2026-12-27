public import Cardinal
public import W3C_CSS

extension W3C.CSS.Selector {
    @frozen public struct Specificity: Sendable, Hashable {
        public var ids: Cardinal
        public var classes: Cardinal
        public var types: Cardinal

        public init(ids: Cardinal = .zero, classes: Cardinal = .zero, types: Cardinal = .zero) {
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
        Self(
            ids: lhs.ids.add.saturating(rhs.ids),
            classes: lhs.classes.add.saturating(rhs.classes),
            types: lhs.types.add.saturating(rhs.types)
        )
    }
}
