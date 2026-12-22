public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum GridTemplateColumns: Property {

        case none

        case tracks([GridTrackSize])

        case named([NamedTrack])

        case `repeat`(Int, [GridTrackSize])

        case autoFill([GridTrackSize])

        case autoFit([GridTrackSize])

        case subgrid

        case global(Global)
    }
}

extension W3C.CSS.GridTemplateColumns {
    public static let property: String = "grid-template-columns"

}

extension W3C.CSS.GridTemplateColumns.NamedTrack {

    public var description: String {
        var result = ""

        if let before {
            result += "[\(before)] "
        }

        result += size.description

        if let after {
            result += " [\(after)]"
        }

        return result
    }
}

extension W3C.CSS.GridTemplateColumns {
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .tracks(let sizes):
            return W3C.CSS.Serialization.joined(sizes, separator: " ")

        case .named(let namedTracks):
            return W3C.CSS.GridTrackSize.lineNamedList(namedTracks.lazy.map { (before: $0.before, size: $0.size, after: $0.after) })

        case .repeat(let count, let sizes):
            let sizeStr = W3C.CSS.Serialization.joined(sizes, separator: " ")
            return "repeat(\(count), \(sizeStr))"

        case .autoFill(let sizes):
            let sizeStr = W3C.CSS.Serialization.joined(sizes, separator: " ")
            return "repeat(auto-fill, \(sizeStr))"

        case .autoFit(let sizes):
            let sizeStr = W3C.CSS.Serialization.joined(sizes, separator: " ")
            return "repeat(auto-fit, \(sizeStr))"

        case .subgrid:
            return "subgrid"

        case .global(let value):
            return value.description
        }
    }
}
