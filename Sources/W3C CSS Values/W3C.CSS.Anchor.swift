public import W3C_CSS_Shared

extension W3C.CSS {
    /// The `anchor()` function: the position of one edge of an anchor element
    /// (CSS Anchor Positioning Level 1, section 3.2). It stands for a length, so it is a leaf of a calculation.
    public struct Anchor: Sendable, Hashable {
        /// The anchor's name, or nil for the element's default anchor.
        public var name: W3C.CSSOM.DashedIdent?

        public var side: Side

        /// The value to use where the anchor cannot be found.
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

