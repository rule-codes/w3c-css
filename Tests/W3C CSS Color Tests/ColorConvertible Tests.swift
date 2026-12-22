import Testing
import W3C
import W3C_CSS
import W3C_CSS_Values

@testable import W3C_CSS_Color

enum `ColorConvertible Tests` {}

extension `ColorConvertible Tests` {
    @Suite
    struct `ColorConvertible - Named Color Shorthands` {
        @Test(arguments: [
            (W3C.CSS.Color.Property.black, "black"),
            (W3C.CSS.Color.Property.silver, "silver"),
            (W3C.CSS.Color.Property.gray, "gray"),
            (W3C.CSS.Color.Property.white, "white"),
            (W3C.CSS.Color.Property.maroon, "maroon"),
            (W3C.CSS.Color.Property.red, "red"),
            (W3C.CSS.Color.Property.purple, "purple"),
            (W3C.CSS.Color.Property.fuchsia, "fuchsia"),
            (W3C.CSS.Color.Property.green, "green"),
            (W3C.CSS.Color.Property.lime, "lime"),
            (W3C.CSS.Color.Property.olive, "olive"),
            (W3C.CSS.Color.Property.yellow, "yellow"),
            (W3C.CSS.Color.Property.navy, "navy"),
            (W3C.CSS.Color.Property.blue, "blue"),
            (W3C.CSS.Color.Property.teal, "teal"),
            (W3C.CSS.Color.Property.aqua, "aqua"),
            (W3C.CSS.Color.Property.orange, "orange"),
            (W3C.CSS.Color.Property.rebeccapurple, "rebeccapurple"),
            (W3C.CSS.Color.Property.aliceblue, "aliceblue"),
            (W3C.CSS.Color.Property.antiquewhite, "antiquewhite"),
            (W3C.CSS.Color.Property.aquamarine, "aquamarine"),
            (W3C.CSS.Color.Property.azure, "azure"),
            (W3C.CSS.Color.Property.beige, "beige"),
            (W3C.CSS.Color.Property.bisque, "bisque"),
            (W3C.CSS.Color.Property.blanchedalmond, "blanchedalmond"),
            (W3C.CSS.Color.Property.blueviolet, "blueviolet"),
            (W3C.CSS.Color.Property.brown, "brown"),
            (W3C.CSS.Color.Property.burlywood, "burlywood"),
            (W3C.CSS.Color.Property.cadetblue, "cadetblue"),
            (W3C.CSS.Color.Property.chartreuse, "chartreuse"),
            (W3C.CSS.Color.Property.chocolate, "chocolate"),
            (W3C.CSS.Color.Property.coral, "coral"),
            (W3C.CSS.Color.Property.cornflowerblue, "cornflowerblue"),
            (W3C.CSS.Color.Property.cornsilk, "cornsilk"),
            (W3C.CSS.Color.Property.crimson, "crimson"),
            (W3C.CSS.Color.Property.cyan, "cyan"),
            (W3C.CSS.Color.Property.darkblue, "darkblue"),
            (W3C.CSS.Color.Property.darkcyan, "darkcyan"),
            (W3C.CSS.Color.Property.darkgoldenrod, "darkgoldenrod"),
            (W3C.CSS.Color.Property.darkgray, "darkgray"),
            (W3C.CSS.Color.Property.darkgreen, "darkgreen"),
            (W3C.CSS.Color.Property.darkgrey, "darkgrey"),
            (W3C.CSS.Color.Property.darkkhaki, "darkkhaki"),
            (W3C.CSS.Color.Property.darkmagenta, "darkmagenta"),
            (W3C.CSS.Color.Property.darkolivegreen, "darkolivegreen"),
            (W3C.CSS.Color.Property.darkorange, "darkorange"),
            (W3C.CSS.Color.Property.darkorchid, "darkorchid"),
            (W3C.CSS.Color.Property.darkred, "darkred"),
            (W3C.CSS.Color.Property.darksalmon, "darksalmon"),
            (W3C.CSS.Color.Property.darkseagreen, "darkseagreen"),
            (W3C.CSS.Color.Property.darkslateblue, "darkslateblue"),
            (W3C.CSS.Color.Property.darkslategray, "darkslategray"),
            (W3C.CSS.Color.Property.darkslategrey, "darkslategrey"),
            (W3C.CSS.Color.Property.darkturquoise, "darkturquoise"),
            (W3C.CSS.Color.Property.darkviolet, "darkviolet"),
            (W3C.CSS.Color.Property.deeppink, "deeppink"),
            (W3C.CSS.Color.Property.deepskyblue, "deepskyblue"),
            (W3C.CSS.Color.Property.dimgray, "dimgray"),
            (W3C.CSS.Color.Property.dimgrey, "dimgrey"),
            (W3C.CSS.Color.Property.dodgerblue, "dodgerblue"),
            (W3C.CSS.Color.Property.firebrick, "firebrick"),
            (W3C.CSS.Color.Property.floralwhite, "floralwhite"),
            (W3C.CSS.Color.Property.forestgreen, "forestgreen"),
            (W3C.CSS.Color.Property.gainsboro, "gainsboro"),
            (W3C.CSS.Color.Property.ghostwhite, "ghostwhite"),
            (W3C.CSS.Color.Property.gold, "gold"),
            (W3C.CSS.Color.Property.goldenrod, "goldenrod"),
            (W3C.CSS.Color.Property.greenyellow, "greenyellow"),
            (W3C.CSS.Color.Property.grey, "grey"),
            (W3C.CSS.Color.Property.honeydew, "honeydew"),
            (W3C.CSS.Color.Property.hotpink, "hotpink"),
            (W3C.CSS.Color.Property.indianred, "indianred"),
            (W3C.CSS.Color.Property.indigo, "indigo"),
            (W3C.CSS.Color.Property.ivory, "ivory"),
            (W3C.CSS.Color.Property.khaki, "khaki"),
            (W3C.CSS.Color.Property.lavender, "lavender"),
            (W3C.CSS.Color.Property.lavenderblush, "lavenderblush"),
            (W3C.CSS.Color.Property.lawngreen, "lawngreen"),
            (W3C.CSS.Color.Property.lemonchiffon, "lemonchiffon"),
            (W3C.CSS.Color.Property.lightblue, "lightblue"),
            (W3C.CSS.Color.Property.lightcoral, "lightcoral"),
            (W3C.CSS.Color.Property.lightcyan, "lightcyan"),
            (W3C.CSS.Color.Property.lightgoldenrodyellow, "lightgoldenrodyellow"),
            (W3C.CSS.Color.Property.lightgray, "lightgray"),
            (W3C.CSS.Color.Property.lightgreen, "lightgreen"),
            (W3C.CSS.Color.Property.lightgrey, "lightgrey"),
            (W3C.CSS.Color.Property.lightpink, "lightpink"),
            (W3C.CSS.Color.Property.lightsalmon, "lightsalmon"),
            (W3C.CSS.Color.Property.lightseagreen, "lightseagreen"),
            (W3C.CSS.Color.Property.lightskyblue, "lightskyblue"),
            (W3C.CSS.Color.Property.lightslategray, "lightslategray"),
            (W3C.CSS.Color.Property.lightslategrey, "lightslategrey"),
            (W3C.CSS.Color.Property.lightsteelblue, "lightsteelblue"),
            (W3C.CSS.Color.Property.lightyellow, "lightyellow"),
            (W3C.CSS.Color.Property.limegreen, "limegreen"),
            (W3C.CSS.Color.Property.linen, "linen"),
            (W3C.CSS.Color.Property.magenta, "magenta"),
            (W3C.CSS.Color.Property.mediumaquamarine, "mediumaquamarine"),
            (W3C.CSS.Color.Property.mediumblue, "mediumblue"),
            (W3C.CSS.Color.Property.mediumorchid, "mediumorchid"),
            (W3C.CSS.Color.Property.mediumpurple, "mediumpurple"),
            (W3C.CSS.Color.Property.mediumseagreen, "mediumseagreen"),
            (W3C.CSS.Color.Property.mediumslateblue, "mediumslateblue"),
            (W3C.CSS.Color.Property.mediumspringgreen, "mediumspringgreen"),
            (W3C.CSS.Color.Property.mediumturquoise, "mediumturquoise"),
            (W3C.CSS.Color.Property.mediumvioletred, "mediumvioletred"),
            (W3C.CSS.Color.Property.midnightblue, "midnightblue"),
            (W3C.CSS.Color.Property.mintcream, "mintcream"),
            (W3C.CSS.Color.Property.mistyrose, "mistyrose"),
            (W3C.CSS.Color.Property.moccasin, "moccasin"),
            (W3C.CSS.Color.Property.navajowhite, "navajowhite"),
            (W3C.CSS.Color.Property.oldlace, "oldlace"),
            (W3C.CSS.Color.Property.olivedrab, "olivedrab"),
            (W3C.CSS.Color.Property.orangered, "orangered"),
            (W3C.CSS.Color.Property.orchid, "orchid"),
            (W3C.CSS.Color.Property.palegoldenrod, "palegoldenrod"),
            (W3C.CSS.Color.Property.palegreen, "palegreen"),
            (W3C.CSS.Color.Property.paleturquoise, "paleturquoise"),
            (W3C.CSS.Color.Property.palevioletred, "palevioletred"),
            (W3C.CSS.Color.Property.papayawhip, "papayawhip"),
            (W3C.CSS.Color.Property.peachpuff, "peachpuff"),
            (W3C.CSS.Color.Property.peru, "peru"),
            (W3C.CSS.Color.Property.pink, "pink"),
            (W3C.CSS.Color.Property.plum, "plum"),
            (W3C.CSS.Color.Property.powderblue, "powderblue"),
            (W3C.CSS.Color.Property.rosybrown, "rosybrown"),
            (W3C.CSS.Color.Property.royalblue, "royalblue"),
            (W3C.CSS.Color.Property.saddlebrown, "saddlebrown"),
            (W3C.CSS.Color.Property.salmon, "salmon"),
            (W3C.CSS.Color.Property.sandybrown, "sandybrown"),
            (W3C.CSS.Color.Property.seagreen, "seagreen"),
            (W3C.CSS.Color.Property.seashell, "seashell"),
            (W3C.CSS.Color.Property.sienna, "sienna"),
            (W3C.CSS.Color.Property.skyblue, "skyblue"),
            (W3C.CSS.Color.Property.slateblue, "slateblue"),
            (W3C.CSS.Color.Property.slategray, "slategray"),
            (W3C.CSS.Color.Property.slategrey, "slategrey"),
            (W3C.CSS.Color.Property.snow, "snow"),
            (W3C.CSS.Color.Property.springgreen, "springgreen"),
            (W3C.CSS.Color.Property.steelblue, "steelblue"),
            (W3C.CSS.Color.Property.tan, "tan"),
            (W3C.CSS.Color.Property.thistle, "thistle"),
            (W3C.CSS.Color.Property.tomato, "tomato"),
            (W3C.CSS.Color.Property.turquoise, "turquoise"),
            (W3C.CSS.Color.Property.violet, "violet"),
            (W3C.CSS.Color.Property.wheat, "wheat"),
            (W3C.CSS.Color.Property.whitesmoke, "whitesmoke"),
            (W3C.CSS.Color.Property.yellowgreen, "yellowgreen"),
            (W3C.CSS.Color.Property.transparent, "transparent"),
            (W3C.CSS.Color.Property.currentColor, "currentColor"),
        ])
        func `the shorthand writes its keyword`(value: W3C.CSS.Color.Property, keyword: String) {
            #expect(value.description == keyword)
        }
    }

    @Suite
    struct `ColorConvertible - Functional Notations` {
        @Test func `components outside their range are clamped`() {
            #expect(W3C.CSS.Color.Property.rgb(300, -1, 128).description == "rgb(255, 0, 128)")
            #expect(W3C.CSS.Color.Property.rgb(red: 300, green: -1, blue: 128) == .rgb(300, -1, 128))
            #expect(W3C.CSS.Color.Property.rgba(red: 0, green: 0, blue: 0, alpha: 2) == .rgba(0, 0, 0, 1))
        }

        @Test func `each labelled form writes what its unlabelled form writes`() {
            let hue: W3C.CSS.Hue = 120
            #expect(W3C.CSS.Color.Property.hsl(hue: hue, saturation: 50, lightness: 40) == .hsl(hue, 50, 40))
            #expect(W3C.CSS.Color.Property.hsla(hue: hue, saturation: 50, lightness: 40, alpha: 0.5) == .hsla(hue, 50, 40, 0.5))
            #expect(W3C.CSS.Color.Property.hwb(hue: hue, whiteness: 10, blackness: 20) == .hwb(hue, 10, 20))
            #expect(W3C.CSS.Color.Property.lab(lightness: 50, aAxis: 10, bAxis: -10) == .lab(50, 10, -10))
            #expect(W3C.CSS.Color.Property.lch(lightness: 50, chroma: 30, hue: 90) == .lch(50, 30, 90))
            #expect(W3C.CSS.Color.Property.oklab(lightness: 0.5, aAxis: 0.1, bAxis: -0.1) == .oklab(0.5, 0.1, -0.1))
            #expect(W3C.CSS.Color.Property.oklch(lightness: 0.5, chroma: 0.1, hue: 90) == .oklch(0.5, 0.1, 90))
        }

        @Test func `a value in each notation is that notation of the color`() {
            #expect(W3C.CSS.Color.Property.hsl(120, 50, 40) == .color(.hsl(hue: 120, saturation: 50, lightness: 40)))
            #expect(W3C.CSS.Color.Property.lch(50, 30, 90) == .color(.lch(lightness: 50, chroma: 30, hue: 90)))
            #expect(W3C.CSS.Color.Property.oklab(0.5, 0.1, -0.1) == .color(.oklab(lightness: 0.5, aAxis: 0.1, bAxis: -0.1)))
            #expect(W3C.CSS.Color.Property.hex("#ff0000").description == "#ff0000")
            #expect(W3C.CSS.Color.Property.named(.teal).description == "teal")
        }
    }
}
