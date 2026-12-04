public import W3C_CSS_Shared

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
