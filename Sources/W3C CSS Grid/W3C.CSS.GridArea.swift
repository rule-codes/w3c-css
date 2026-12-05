public import Cardinal
public import W3C_CSS_Shared

extension W3C.CSS {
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

    /// A span over `count` tracks.
    public static func span(_ count: Cardinal) -> Self {
        .span(count.description)
    }

    @available(*, deprecated, message: "rewrite: span(Cardinal(UInt(clamping: $0)))")
    @_disfavoredOverload
    public static func span(_ value: some BinaryInteger) -> Self {
        .span("\(value)")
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
