public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public enum RelativeSize: String, Sendable, Hashable, CaseIterable {

        case smaller

        case larger
    }
}

extension W3C.CSS.RelativeSize: CustomStringConvertible {

    public var description: String {
        rawValue
    }
}
