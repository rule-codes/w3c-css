public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct NestingSelector: Sendable, Hashable {

        public init() {}

    }
}

extension W3C.CSS.NestingSelector {

    public static let nesting = W3C.CSS.NestingSelector()
}

extension W3C.CSS.NestingSelector: CustomStringConvertible {

    public var description: String {
        return "&"
    }
}
