public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public enum DisplayBox: String, Sendable, Hashable {

        case none

        case contents
    }
}

extension W3C.CSS.DisplayBox: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}
