public import W3C_CSS_Shared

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
