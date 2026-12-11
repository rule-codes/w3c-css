public import Cardinal
public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum GridArea: Property {

        case auto

        case name(String)

        case area(GridAreaCoordinates)

        case span(String)

        case global(Global)
    }
}

extension W3C.CSS.GridArea {
    public static let property: String = "grid-area"

    public static func span(_ count: Cardinal) -> Self {
        .span(count.description)
    }

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .name(let name):
            return name

        case .area(let area):
            return area.description

        case .span(let name):
            return "span \(name)"

        case .global(let value):
            return value.description
        }
    }
}
