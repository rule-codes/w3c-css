extension W3C.CSS.BoxEdge {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Layout: String, Sendable, Hashable {
        case contentBox = "content-box"
        case paddingBox = "padding-box"
        case borderBox = "border-box"
        case marginBox = "margin-box"
    }
}
