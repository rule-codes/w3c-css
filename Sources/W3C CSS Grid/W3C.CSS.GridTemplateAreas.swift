public import W3C_CSS_Shared

extension W3C.CSS {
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
            return areas.map { W3C.CSSOM.String($0).description }.joined(separator: " ")

        case .global(let value):
            return value.description
        }
    }
}
