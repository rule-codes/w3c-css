public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a record of parts; later CSS levels add parts
    public struct Anchor: Sendable, Hashable {
        public var name: W3C.CSSOM.DashedIdent?

        public var side: Side

        public var fallback: LengthPercentage?

        public init(_ name: W3C.CSSOM.DashedIdent? = nil, _ side: Side, fallback: LengthPercentage? = nil) {
            self.name = name
            self.side = side
            self.fallback = fallback
        }
    }
}

extension W3C.CSS.Anchor: CustomStringConvertible {
    public var description: String {
        var parts = name.map { "\($0) \(side)" } ?? side.description
        if let fallback { parts += ", \(fallback)" }
        return "anchor(\(parts))"
    }
}
