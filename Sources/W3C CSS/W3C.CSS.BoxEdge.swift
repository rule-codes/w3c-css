extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum BoxEdge: String, Sendable, Hashable {

        case contentBox = "content-box"

        case paddingBox = "padding-box"

        case borderBox = "border-box"

        case marginBox = "margin-box"

        case fillBox = "fill-box"

        case strokeBox = "stroke-box"

        case viewBox = "view-box"
    }
}

extension W3C.CSS.BoxEdge {
}

extension W3C.CSS.BoxEdge: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}

extension W3C.CSS.BoxEdge.Visual: CustomStringConvertible {
    public var description: String { return rawValue }
}

extension W3C.CSS.BoxEdge.Layout: CustomStringConvertible {
    public var description: String { return rawValue }
}

extension W3C.CSS.BoxEdge.Paint: CustomStringConvertible {
    public var description: String { return rawValue }
}

extension W3C.CSS.BoxEdge.Coordinate: CustomStringConvertible {
    public var description: String { return rawValue }
}

extension W3C.CSS.BoxEdge.Geometry: CustomStringConvertible {
    public var description: String { return rawValue }
}
