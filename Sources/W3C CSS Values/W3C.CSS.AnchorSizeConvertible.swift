public import W3C_CSS

extension W3C.CSS {
    public protocol AnchorSizeConvertible: CalculationConvertible {}
}

extension W3C.CSS.AnchorSizeConvertible {
    public static func anchorSize(_ size: W3C.CSS.Anchor.Size) -> Self {
        .calc(.anchorSize(size))
    }

    public static func anchorSize(
        _ name: W3C.CSSOM.DashedIdent? = nil,
        _ dimension: W3C.CSS.Anchor.Size.Dimension? = nil,
        fallback: W3C.CSS.LengthPercentage? = nil
    ) -> Self {
        .calc(.anchorSize(.init(name, dimension, fallback: fallback)))
    }
}
