public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum ColumnWidth: Property, LengthConvertible {

        case auto

        case length(Length)

        case global(Global)
    }
}

extension W3C.CSS.ColumnWidth {
    public static let property: String = "column-width"
}

extension W3C.CSS.ColumnWidth: CustomStringConvertible {
    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .length(let length):
            return length.description

        case .global(let global):
            return global.description
        }
    }
}
