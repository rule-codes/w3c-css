public import W3C_CSS

extension W3C.CSS.Anchor {
    /// The `anchor-size()` function: one dimension of an anchor element (CSS Anchor Positioning Level 1, section 4.1).
    public struct Size: Sendable, Hashable {
        /// The anchor's name, or nil for the element's default anchor.
        public var name: W3C.CSSOM.DashedIdent?

        /// The dimension to read, or nil for the dimension of the property it is used in.
        public var dimension: Dimension?

        /// The value to use where the anchor cannot be found.
        public var fallback: W3C.CSS.LengthPercentage?

        public init(_ name: W3C.CSSOM.DashedIdent? = nil, _ dimension: Dimension? = nil, fallback: W3C.CSS.LengthPercentage? = nil) {
            self.name = name
            self.dimension = dimension
            self.fallback = fallback
        }
    }
}

extension W3C.CSS.Anchor.Size: CustomStringConvertible {
    public var description: String {
        var parts = name?.description ?? ""
        if let dimension { parts += parts.isEmpty ? dimension.rawValue : " \(dimension.rawValue)" }
        if let fallback { parts += parts.isEmpty ? fallback.description : ", \(fallback)" }
        return "anchor-size(\(parts))"
    }
}
