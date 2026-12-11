public import W3C_CSS

extension W3C.CSS {
    public protocol AnchorConvertible: CalculationConvertible {}
}

extension W3C.CSS.AnchorConvertible {
    public static func anchor(_ anchor: W3C.CSS.Anchor) -> Self {
        .calc(.anchor(anchor))
    }

    public static func anchor(_ name: W3C.CSSOM.DashedIdent? = nil, _ side: W3C.CSS.Anchor.Side, fallback: W3C.CSS.LengthPercentage? = nil) -> Self {
        .calc(.anchor(.init(name, side, fallback: fallback)))
    }
}
