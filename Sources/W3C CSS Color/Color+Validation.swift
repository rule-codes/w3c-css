public import W3C
public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.Color.Property {

    @frozen public struct Safe {}
}

extension W3C.CSS.Color.Property.Safe {

    public static func rgb(_ red: some BinaryInteger, _ green: some BinaryInteger, _ blue: some BinaryInteger) -> W3C.CSS.Color.Property {
        return W3C.CSS.Color.Property.validatedRGB(red, green, blue)
    }

    public static func rgba(_ red: some BinaryInteger, _ green: some BinaryInteger, _ blue: some BinaryInteger, _ alpha: Double) -> W3C.CSS.Color.Property {
        return W3C.CSS.Color.Property.validatedRGBA(red, green, blue, alpha)
    }

    public static func hsl(_ hue: W3C.CSS.Hue, _ saturation: Double, _ lightness: Double) -> W3C.CSS.Color.Property {
        return W3C.CSS.Color.Property.validatedHSL(hue, saturation, lightness)
    }

    public static func hsla(
        _ hue: W3C.CSS.Hue,
        _ saturation: Double,
        _ lightness: Double,
        _ alpha: Double
    ) -> W3C.CSS.Color.Property {
        return W3C.CSS.Color.Property.validatedHSLA(hue, saturation, lightness, alpha)
    }

    public static func hwb(_ hue: W3C.CSS.Hue, _ whiteness: Double, _ blackness: Double) -> W3C.CSS.Color.Property {
        return W3C.CSS.Color.Property.validatedHWB(hue, whiteness, blackness)
    }

    public static func oklch(
        _ lightness: Double,
        _ chroma: Double,
        _ hue: Double
    ) -> W3C.CSS.Color.Property {
        return W3C.CSS.Color.Property.validatedOklch(lightness, chroma, hue)
    }
}

extension W3C.CSS.Color.Property.Safe: Swift.Equatable {}
extension W3C.CSS.Color.Property.Safe: Swift.Hashable {}
