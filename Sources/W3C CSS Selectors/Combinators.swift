public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct DescendantCombinator: Sendable, Hashable {

        public init() {}
    }
}

extension W3C.CSS.DescendantCombinator: CustomStringConvertible {

    public var description: String {
        return " "
    }
}

extension W3C.CSS.ChildCombinator: CustomStringConvertible {

    public var description: String {
        return " > "
    }
}

extension W3C.CSS.AdjacentSiblingCombinator: CustomStringConvertible {

    public var description: String {
        return " + "
    }
}

extension W3C.CSS.GeneralSiblingCombinator: CustomStringConvertible {

    public var description: String {
        return " ~ "
    }
}

extension W3C.CSS.ColumnCombinator: CustomStringConvertible {

    public var description: String {
        return " || "
    }
}
