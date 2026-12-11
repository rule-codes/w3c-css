public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum GridTemplate: Property {

        case none

        case rowsColumns([GridTrackSize], [GridTrackSize])

        case namedAreas([AreaRow], columns: [GridTrackSize]? = nil)

        case global(Global)
    }
}

extension W3C.CSS.GridTemplate {
    public static let property: String = "grid-template"

}

extension W3C.CSS.GridTemplate.AreaRow {

    public var description: String {
        var result = ""

        if let lineNamesBefore, !lineNamesBefore.isEmpty {
            result += "[\(W3C.CSS.Serialization.joined(lineNamesBefore, separator: " ") { W3C.CSSOM.Ident($0).description })] "
        }

        result += W3C.CSSOM.String(area).description

        if let size {
            result += " \(size)"
        }

        if let lineNamesAfter, !lineNamesAfter.isEmpty {
            result += " [\(W3C.CSS.Serialization.joined(lineNamesAfter, separator: " ") { W3C.CSSOM.Ident($0).description })]"
        }

        return result
    }
}

extension W3C.CSS.GridTemplate {
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .rowsColumns(let rows, let columns):
            let rowsStr = W3C.CSS.Serialization.joined(rows, separator: " ")
            let columnsStr = W3C.CSS.Serialization.joined(columns, separator: " ")
            return "\(rowsStr) / \(columnsStr)"

        case .namedAreas(let rows, let columns):
            let rowsStr = W3C.CSS.Serialization.joined(rows, separator: " ") { $0.description }

            if let columns, !columns.isEmpty {
                let columnsStr = W3C.CSS.Serialization.joined(columns, separator: " ")
                return "\(rowsStr) / \(columnsStr)"
            }

            return rowsStr

        case .global(let value):
            return value.description
        }
    }
}
