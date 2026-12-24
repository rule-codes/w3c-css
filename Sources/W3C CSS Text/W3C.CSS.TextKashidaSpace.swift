public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextKashidaSpace: Property {

        case none

        case percentage(Percentage)

        case global(Global)
    }
}

extension W3C.CSS.TextKashidaSpace {
    public static let property: String = "text-kashida-space"
}

extension W3C.CSS.TextKashidaSpace: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return W3C.CSS.Percentage(0).description

        case .percentage(let percentage):
            return percentage.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TextKashidaSpace {

    public static let off = W3C.CSS.TextKashidaSpace.none

    public static let normal = W3C.CSS.TextKashidaSpace.percentage(50)

    public static let full = W3C.CSS.TextKashidaSpace.percentage(100)
}
