public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum OverflowWrap: Property, Sendable, Hashable, CustomStringConvertible {

        case normal

        case anywhere

        case breakWord

        case global(Global)
    }
}

extension W3C.CSS.OverflowWrap {
    public static let property: String = "overflow-wrap"

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .anywhere:
            return "anywhere"

        case .breakWord:
            return "break-word"

        case .global(let global):
            return global.description
        }
    }
}
