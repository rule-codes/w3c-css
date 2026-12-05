public import W3C_CSS_Shared
import W3C_CSS_Variables

extension W3C.CSS {
    public indirect enum Color: Sendable, Hashable {

        case named(W3C.CSS.NamedColor)

        case hex(W3C.CSS.HexColor)

        case rgb(Int, Int, Int)

        case rgba(Int, Int, Int, Double)

        case hsl(W3C.CSS.Hue, Double, Double)

        case hsla(W3C.CSS.Hue, Double, Double, Double)

        case hwb(W3C.CSS.Hue, Double, Double)

        case lab(Double, Double, Double)

        case lch(Double, Double, Double)

        case oklab(Double, Double, Double)

        case oklch(Double, Double, Double)

        case mix(ColorInterpolationMethod, Color, Color, Double? = nil)

        case system(W3C.CSS.SystemColor)

        case currentColor

        case transparent

        /// `light-dark()` (CSS Color Level 5, section 13): the first colour where the element's used
        /// colour scheme is light or unknown, the second where it is dark. The scheme comes from
        /// `color-scheme`, so without it the light colour is used.
        case lightDark(Color, Color)

        /// A custom property in place of the colour.
        case substitution(W3C.CSS.Substitution)
    }
}

extension W3C.CSS.Color: W3C.CSS.SubstitutionConvertible {}

extension W3C.CSS.Color: CustomStringConvertible {

    public var description: String {
        switch self {
        case .named(let name):
            return name.description

        case .hex(let hex):
            return hex.description

        case .rgb(let r, let g, let b):
            return "rgb(\(r), \(g), \(b))"

        case .rgba(let r, let g, let b, let a):
            return "rgba(\(r), \(g), \(b), \(a.formatted(Formatter.Number())))"

        case .hsl(let h, let s, let l):
            return "hsl(\(h), \(s.formatted(Formatter.Number()))%, \(l.formatted(Formatter.Number()))%)"

        case .hsla(let h, let s, let l, let a):
            return
                "hsla(\(h), \(s.formatted(Formatter.Number()))%, \(l.formatted(Formatter.Number()))%, \(a.formatted(Formatter.Number())))"

        case .hwb(let h, let w, let b):
            return "hwb(\(h) \(w.formatted(Formatter.Number()))% \(b.formatted(Formatter.Number()))%)"

        case .lab(let l, let a, let b):
            return "lab(\(l.formatted(Formatter.Number()))% \(a.formatted(Formatter.Number())) \(b.formatted(Formatter.Number())))"

        case .lch(let l, let c, let h):
            return "lch(\(l.formatted(Formatter.Number()))% \(c.formatted(Formatter.Number())) \(h.formatted(Formatter.Number())))"

        case .oklab(let l, let a, let b):
            return "oklab(\(l.formatted(Formatter.Number())) \(a.formatted(Formatter.Number())) \(b.formatted(Formatter.Number())))"

        case .oklch(let l, let c, let h):
            return "oklch(\(l.formatted(Formatter.Number())) \(c.formatted(Formatter.Number())) \(h.formatted(Formatter.Number())))"

        case .mix(let method, let color1, let color2, let percentage):
            guard let percentage else {
                return "color-mix(\(method), \(color1), \(color2))"
            }
            return
                "color-mix(\(method), \(color1), \(color2) \(percentage.formatted(Formatter.Number()))%)"

        case .system(let color):
            return color.description

        case .currentColor:
            return "currentColor"

        case .transparent:
            return "transparent"

        case .lightDark(let light, let dark):
            return "light-dark(\(light), \(dark))"

        case .substitution(let substitution):
            return substitution.description
        }
    }
}

extension W3C.CSS.Color {

    public static func lightDark(light: W3C.CSS.Color, dark: W3C.CSS.Color) -> W3C.CSS.Color {
        .lightDark(light, dark)
    }

    public static func hex(_ hex: String) -> W3C.CSS.Color {
        return .hex(W3C.CSS.HexColor(hex))
    }

    public static func rgb(red: some BinaryInteger, green: some BinaryInteger, blue: some BinaryInteger) -> W3C.CSS.Color {
        return .rgb(Int(red), Int(green), Int(blue))
    }

    public static func rgba(red: some BinaryInteger, green: some BinaryInteger, blue: some BinaryInteger, alpha: Double) -> W3C.CSS.Color {
        return .rgba(Int(red), Int(green), Int(blue), alpha)
    }

    public static func hsl(hue: W3C.CSS.Hue, saturation: Double, lightness: Double) -> W3C.CSS.Color {
        return .hsl(hue, saturation, lightness)
    }

    public static func hsla(hue: W3C.CSS.Hue, saturation: Double, lightness: Double, alpha: Double) -> W3C.CSS.Color {
        return .hsla(hue, saturation, lightness, alpha)
    }

    public static func hwb(hue: W3C.CSS.Hue, whiteness: Double, blackness: Double) -> W3C.CSS.Color {
        return .hwb(hue, whiteness, blackness)
    }

    public static func lab(lightness: Double, aAxis: Double, bAxis: Double) -> W3C.CSS.Color {
        return .lab(lightness, aAxis, bAxis)
    }

    public static func lch(lightness: Double, chroma: Double, hue: Double) -> W3C.CSS.Color {
        return .lch(lightness, chroma, hue)
    }

    public static func oklab(lightness: Double, aAxis: Double, bAxis: Double) -> W3C.CSS.Color {
        return .oklab(lightness, aAxis, bAxis)
    }

    public static func oklch(lightness: Double, chroma: Double, hue: Double) -> W3C.CSS.Color {
        return .oklch(lightness, chroma, hue)
    }
}
