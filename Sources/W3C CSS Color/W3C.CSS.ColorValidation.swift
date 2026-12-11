public import W3C
public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum ColorValidation {}
}

extension W3C.CSS.ColorValidation {

    public static func validateRGB(
        _ red: some BinaryInteger,
        _ green: some BinaryInteger,
        _ blue: some BinaryInteger
    ) -> (red: Int, green: Int, blue: Int) {
        return (
            Swift.min(255, Swift.max(0, Int(clamping: red))),
            Swift.min(255, Swift.max(0, Int(clamping: green))),
            Swift.min(255, Swift.max(0, Int(clamping: blue)))
        )
    }

    public static func validateRGBA(
        _ red: some BinaryInteger,
        _ green: some BinaryInteger,
        _ blue: some BinaryInteger,
        _ alpha: Double
    ) -> (red: Int, green: Int, blue: Int, alpha: Double) {
        return (
            Swift.min(255, Swift.max(0, Int(clamping: red))),
            Swift.min(255, Swift.max(0, Int(clamping: green))),
            Swift.min(255, Swift.max(0, Int(clamping: blue))),
            Swift.min(1.0, Swift.max(0.0, alpha))
        )
    }

    public static func validateHSL(
        _ hue: W3C.CSS.Hue,
        _ saturation: Double,
        _ lightness: Double
    ) -> (hue: W3C.CSS.Hue, saturation: Double, lightness: Double) {
        return (
            hue,
            Swift.min(100, Swift.max(0, saturation)),
            Swift.min(100, Swift.max(0, lightness))
        )
    }

    public static func validateHSLA(
        _ hue: W3C.CSS.Hue,
        _ saturation: Double,
        _ lightness: Double,
        _ alpha: Double
    ) -> (hue: W3C.CSS.Hue, saturation: Double, lightness: Double, alpha: Double) {
        return (
            hue,
            Swift.min(100, Swift.max(0, saturation)),
            Swift.min(100, Swift.max(0, lightness)),
            Swift.min(1.0, Swift.max(0.0, alpha))
        )
    }

    public static func validateHWB(
        _ hue: W3C.CSS.Hue,
        _ whiteness: Double,
        _ blackness: Double
    ) -> (hue: W3C.CSS.Hue, whiteness: Double, blackness: Double) {
        return (
            hue,
            Swift.min(100, Swift.max(0, whiteness)),
            Swift.min(100, Swift.max(0, blackness))
        )
    }

    public static func validateOklch(
        _ lightness: Double,
        _ chroma: Double,
        _ hue: Double
    ) -> (lightness: Double, chroma: Double, hue: Double) {
        return (
            Swift.min(1.0, Swift.max(0.0, lightness)),
            Swift.max(0, chroma),
            hue.truncatingRemainder(dividingBy: 360)
        )
    }
}

extension W3C.CSS.Color.Property {

    public static func validatedRGB(_ red: some BinaryInteger, _ green: some BinaryInteger, _ blue: some BinaryInteger) -> W3C.CSS.Color.Property {
        let validated = W3C.CSS.ColorValidation.validateRGB(red, green, blue)
        return .rgb(validated.red, validated.green, validated.blue)
    }

    public static func validatedRGBA(
        _ red: some BinaryInteger,
        _ green: some BinaryInteger,
        _ blue: some BinaryInteger,
        _ alpha: Double
    ) -> W3C.CSS.Color.Property {
        let validated = W3C.CSS.ColorValidation.validateRGBA(red, green, blue, alpha)
        return .rgba(validated.red, validated.green, validated.blue, validated.alpha)
    }

    public static func validatedHSL(_ hue: W3C.CSS.Hue, _ saturation: Double, _ lightness: Double) -> W3C.CSS.Color.Property {
        let validated = W3C.CSS.ColorValidation.validateHSL(hue, saturation, lightness)
        return .hsl(validated.hue, validated.saturation, validated.lightness)
    }

    public static func validatedHSLA(
        _ hue: W3C.CSS.Hue,
        _ saturation: Double,
        _ lightness: Double,
        _ alpha: Double
    ) -> W3C.CSS.Color.Property {
        let validated = W3C.CSS.ColorValidation.validateHSLA(hue, saturation, lightness, alpha)
        return .hsla(validated.hue, validated.saturation, validated.lightness, validated.alpha)
    }

    public static func validatedHWB(_ hue: W3C.CSS.Hue, _ whiteness: Double, _ blackness: Double) -> W3C.CSS.Color.Property {
        let validated = W3C.CSS.ColorValidation.validateHWB(hue, whiteness, blackness)
        return .hwb(validated.hue, validated.whiteness, validated.blackness)
    }

    public static func validatedOklch(
        _ lightness: Double,
        _ chroma: Double,
        _ hue: Double
    ) -> W3C.CSS.Color.Property {
        let validated = W3C.CSS.ColorValidation.validateOklch(lightness, chroma, hue)
        return .oklch(.init(validated.lightness), .init(validated.chroma), .init(validated.hue))
    }
}
