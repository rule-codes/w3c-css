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

    public static func span(_ value: Int) -> Self {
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

extension W3C.CSS.GridAreaCoordinates {
    public var description: String {
        guard let rowEnd, let columnEnd else {
            return "\(rowStart) / \(columnStart)"
        }
        return "\(rowStart) / \(columnStart) / \(rowEnd) / \(columnEnd)"
    }
}
