public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public enum DisplayBox: String, Sendable, Hashable {

        case none

        case contents
    }
}

extension W3C.CSS.DisplayBox: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}
