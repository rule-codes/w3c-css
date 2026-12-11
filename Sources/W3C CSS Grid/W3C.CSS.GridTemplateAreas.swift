public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum GridTemplateAreas: Property {

        case none

        case areas([String])

        case global(Global)
    }
}

extension W3C.CSS.GridTemplateAreas {
    public static let property: String = "grid-template-areas"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .areas(let areas):
            return W3C.CSS.Serialization.joined(areas, separator: " ") { W3C.CSSOM.String($0).description }

        case .global(let value):
            return value.description
        }
    }
}
