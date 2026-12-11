public import W3C
public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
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
