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

extension W3C.CSS.Anchor {
    public enum Side: Sendable, Hashable {
        case inside
        case outside
        case top
        case left
        case right
        case bottom
        case start
        case end
        case selfStart
        case selfEnd
        case center
        case percentage(W3C.CSS.Percentage)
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

extension W3C.CSS.Anchor.Size {
    public enum Dimension: String, Sendable, Hashable, CaseIterable {
        case width
        case height
        case block
        case inline
        case selfBlock = "self-block"
        case selfInline = "self-inline"
    }
}

extension W3C.CSS.Anchor.Size: CustomStringConvertible {
    public var description: String {
        var parts = [name?.description, dimension?.rawValue].compactMap { $0 }.joined(separator: " ")
        if let fallback { parts += parts.isEmpty ? fallback.description : ", \(fallback)" }
        return "anchor-size(\(parts))"
    }
}

extension W3C.CSS {
    /// A property that accepts `anchor()`: the inset properties (CSS Anchor Positioning Level 1, section 3.2).
    public protocol AnchorConvertible: CalculationConvertible {}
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

extension W3C.CSS {
    /// A property that accepts `anchor-size()`: the sizing, inset and margin properties
    /// (CSS Anchor Positioning Level 1, section 4.1).
    public protocol AnchorSizeConvertible: CalculationConvertible {}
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
