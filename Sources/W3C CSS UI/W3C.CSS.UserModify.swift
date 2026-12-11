public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum UserModify: Property {

        case readOnly

        case readWrite

        case readWritePlaintextOnly

        case writeOnly

        case global(Global)
    }
}

extension W3C.CSS.UserModify {
    public static let property: String = "user-modify"

    public var description: String {
        switch self {
        case .readOnly: return "read-only"
        case .readWrite: return "read-write"
        case .readWritePlaintextOnly: return "read-write-plaintext-only"
        case .writeOnly: return "write-only"
        case .global(let global): return global.description
        }
    }
}
