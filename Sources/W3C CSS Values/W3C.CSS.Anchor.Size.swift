public import W3C_CSS

extension W3C.CSS.Anchor {
    // UNFROZEN: a record of parts; later CSS levels add parts
    public struct Size: Sendable, Hashable {
        public var name: W3C.CSSOM.DashedIdent?

        public var dimension: Dimension?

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
