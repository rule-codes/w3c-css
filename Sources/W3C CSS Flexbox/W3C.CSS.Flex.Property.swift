public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.Flex {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Property: W3C.CSS.Property {

        case initial

        case auto

        case none

        case custom(grow: W3C.CSS.FlexGrow, shrink: W3C.CSS.FlexShrink, basis: W3C.CSS.FlexBasis)

        case global(W3C.CSS.Global)
    }
}

extension W3C.CSS.Flex.Property {
    public static let property: String = "flex"

    public var description: String {
        switch self {
        case .initial:
            return "initial"

        case .auto:
            return "auto"

        case .none:
            return "none"

        case .custom(let grow, let shrink, let basis):
            return "\(grow) \(shrink) \(basis)"

        case .global(let value):
            return value.description
        }
    }
}
