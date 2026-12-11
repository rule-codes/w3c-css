public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FlexFlow: Property {

        case flexFlow(FlexDirection, FlexWrap)

        case global(Global)
    }
}

extension W3C.CSS.FlexFlow {
    public static let property: String = "flex-flow"

    public var description: String {
        switch self {
        case .flexFlow(let direction, let wrap):
            return "\(direction) \(wrap)"

        case .global(let value):
            return value.description
        }
    }
}
