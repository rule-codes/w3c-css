public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct UniversalSelector: Sendable, Hashable {

        public init() {}

    }
}

extension W3C.CSS.UniversalSelector {

    public static let universal = W3C.CSS.UniversalSelector()
}

extension W3C.CSS.UniversalSelector: CustomStringConvertible {

    public var description: String {
        return "*"
    }
}
