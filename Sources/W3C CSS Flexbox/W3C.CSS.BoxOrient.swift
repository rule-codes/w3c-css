public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BoxOrient: Property {

        case horizontal

        case vertical

        case inlineAxis

        case blockAxis

        case global(Global)
    }
}

extension W3C.CSS.BoxOrient {
    public static let property: String = "box-orient"

    public var description: String {
        switch self {
        case .horizontal:
            return "horizontal"

        case .vertical:
            return "vertical"

        case .inlineAxis:
            return "inline-axis"

        case .blockAxis:
            return "block-axis"

        case .global(let global):
            return global.description
        }
    }
}
