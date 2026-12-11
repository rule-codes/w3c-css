public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Columns: Property {

        case both(ColumnWidth, ColumnCount)

        case width(ColumnWidth)

        case count(ColumnCount)

        case global(Global)
    }
}

extension W3C.CSS.Columns {
    public static let property: String = "columns"
}

extension W3C.CSS.Columns: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.Columns {
        .width(.init(length))
    }
}

extension W3C.CSS.Columns: CustomStringConvertible {
    public var description: String {
        switch self {
        case .both(let width, let count):
            return "\(width) \(count)"

        case .width(let width):
            return width.description

        case .count(let count):
            return count.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Columns {

    public static let auto: W3C.CSS.Columns = .count(.auto)

}
