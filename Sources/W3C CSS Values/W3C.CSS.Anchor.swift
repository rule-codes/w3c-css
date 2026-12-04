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

extension W3C.CSS.Anchor.Side: CustomStringConvertible {
    public var description: String {
        switch self {
        case .inside: "inside"
        case .outside: "outside"
        case .top: "top"
        case .left: "left"
        case .right: "right"
        case .bottom: "bottom"
        case .start: "start"
        case .end: "end"
        case .selfStart: "self-start"
        case .selfEnd: "self-end"
        case .center: "center"
        case .percentage(let percentage): percentage.description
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

extension W3C.CSS.Anchor.Size: CustomStringConvertible {
    public var description: String {
        var parts = [name?.description, dimension?.rawValue].compactMap { $0 }.joined(separator: " ")
        if let fallback { parts += parts.isEmpty ? fallback.description : ", \(fallback)" }
        return "anchor-size(\(parts))"
    }
}

extension W3C.CSS.AnchorConvertible {
    /// The edge of an anchor element: `anchor(--bar bottom)`.
    public static func anchor(_ anchor: W3C.CSS.Anchor) -> Self {
        .calc(.anchor(anchor))
    }

    /// The edge of an anchor element, with the value to use where the anchor cannot be found.
    public static func anchor(_ name: W3C.CSSOM.DashedIdent? = nil, _ side: W3C.CSS.Anchor.Side, fallback: W3C.CSS.LengthPercentage? = nil) -> Self {
        .calc(.anchor(.init(name, side, fallback: fallback)))
    }
}

extension W3C.CSS.AnchorSizeConvertible {
    /// One dimension of an anchor element: `anchor-size(--bar width)`.
    public static func anchorSize(_ size: W3C.CSS.Anchor.Size) -> Self {
        .calc(.anchorSize(size))
    }

    /// One dimension of an anchor element, with the value to use where the anchor cannot be found.
    public static func anchorSize(
        _ name: W3C.CSSOM.DashedIdent? = nil,
        _ dimension: W3C.CSS.Anchor.Size.Dimension? = nil,
        fallback: W3C.CSS.LengthPercentage? = nil
    ) -> Self {
        .calc(.anchorSize(.init(name, dimension, fallback: fallback)))
    }
}
