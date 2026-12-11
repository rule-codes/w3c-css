public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ContainerName: Property {

        case none

        case name(W3C.CSSOM.Ident)

        case names([W3C.CSSOM.Ident])

        case global(Global)
    }
}

extension W3C.CSS.ContainerName {
    public static let property: String = "container-name"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .name(let name):
            return name.description

        case .names(let names):
            return W3C.CSS.Serialization.joined(names, separator: " ")

        case .global(let value):
            return value.description
        }
    }
}
