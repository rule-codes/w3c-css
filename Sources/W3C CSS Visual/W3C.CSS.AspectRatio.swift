public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AspectRatio: Property {

        case auto

        case ratio(Ratio)

        case autoWithFallback(Ratio)

        case ratioWithAuto(Ratio)

        case global(Global)
    }
}

extension W3C.CSS.AspectRatio {
    public static let property: String = "aspect-ratio"

    public static func ratio(
        _ width: Double,
        _ height: Double
    ) throws(W3C.CSS.Ratio.Error) -> W3C.CSS.AspectRatio {
        return try .ratio(W3C.CSS.Ratio(width, height))
    }

    public static func ratio(_ width: some BinaryInteger, _ height: some BinaryInteger) throws(W3C.CSS.Ratio.Error) -> W3C.CSS.AspectRatio {
        return try .ratio(W3C.CSS.Ratio(width, height))
    }

    public static func square() -> W3C.CSS.AspectRatio {
        return .ratio(W3C.CSS.Ratio.square)
    }

    public static func widescreen() -> W3C.CSS.AspectRatio {
        return .ratio(W3C.CSS.Ratio.widescreen)
    }
}

extension W3C.CSS.AspectRatio: CustomStringConvertible {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .ratio(let ratio):
            return ratio.description

        case .autoWithFallback(let ratio):
            return "auto \(ratio.description)"

        case .ratioWithAuto(let ratio):
            return "\(ratio.description) auto"

        case .global(let global):
            return global.description
        }
    }
}
