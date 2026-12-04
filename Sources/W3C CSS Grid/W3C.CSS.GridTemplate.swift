public import W3C_CSS_Shared

extension W3C.CSS {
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
            result += "[\(lineNamesBefore.map { W3C.CSSOM.Ident($0).description }.joined(separator: " "))] "
        }

        result += W3C.CSSOM.String(area).description

        if let size {
            result += " \(size)"
        }

        if let lineNamesAfter, !lineNamesAfter.isEmpty {
            result += " [\(lineNamesAfter.map { W3C.CSSOM.Ident($0).description }.joined(separator: " "))]"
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
            let rowsStr = rows.map { $0.description }.joined(separator: " ")
            let columnsStr = columns.map { $0.description }.joined(separator: " ")
            return "\(rowsStr) / \(columnsStr)"

        case .namedAreas(let rows, let columns):
            let rowsStr = rows.map { $0.description }.joined(separator: " ")

            if let columns, !columns.isEmpty {
                let columnsStr = columns.map { $0.description }.joined(separator: " ")
                return "\(rowsStr) / \(columnsStr)"
            }

            return rowsStr

        case .global(let value):
            return value.description
        }
    }
}
