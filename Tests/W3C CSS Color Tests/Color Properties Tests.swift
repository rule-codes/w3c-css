import Testing
import W3C
import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

@testable import W3C_CSS_Color

enum `Color Properties Tests` {}

extension `Color Properties Tests` {
    @Suite
    struct `Color Properties - Validated Components` {
        @Test func `validated colors clamp each component to its range`() {
            let safe = W3C.CSS.Color.Property.Safe.self
            #expect(safe.rgb(300, -5, 7) == .rgb(255, 0, 7))
            #expect(safe.rgba(300, -5, 7, 2) == .rgba(255, 0, 7, 1))
            #expect(safe.hsl(120, 150, -1) == .hsl(120, 100, 0))
            #expect(safe.hsla(120, 150, -1, -1) == .hsla(120, 100, 0, 0))
            #expect(safe.hwb(120, 150, -1) == .hwb(120, 100, 0))
            #expect(safe.oklch(2, -1, 400) == .oklch(1, 0, 40))
        }
    }

    @Suite
    struct `Color Properties - Opacity` {
        @Test func `opacity is clamped and written as a number`() {
            #expect(W3C.CSS.Opacity.transparent.description == "0")
            #expect(W3C.CSS.Opacity.opaque.description == "1")
            #expect(W3C.CSS.Opacity.value(0.25).description == "0.25")
            #expect(W3C.CSS.Opacity(7).description == "1")
            #expect((0.5 as W3C.CSS.Opacity).description == "0.5")
            #expect((1 as W3C.CSS.Opacity) == .opaque)
            #expect(W3C.CSS.Opacity.number(0.5).description == "0.5")
            #expect(W3C.CSS.Opacity.percentage(50).description == "50%")
        }

        @Test func `flood opacity takes a number from zero to one and a percentage beyond`() {
            #expect(W3C.CSS.FloodOpacity(0.5).description == "0.5")
            #expect(W3C.CSS.FloodOpacity(50.0).description == "50%")
            #expect(W3C.CSS.FloodOpacity(W3C.CSS.Percentage(30)).description == "30%")
        }
    }

    @Suite
    struct `Color Properties - Color Scheme` {
        @Test func `a scheme writes its keywords and only when it may not be overridden`() {
            #expect(W3C.CSS.ColorScheme.normal.description == "normal")
            #expect(W3C.CSS.ColorScheme.light.description == "light")
            #expect(W3C.CSS.ColorScheme.dark.description == "dark")
            #expect(W3C.CSS.ColorScheme.schemes([.light, .dark], override: .allowed).description == "light dark")
            #expect(W3C.CSS.ColorScheme.scheme(.light, override: .forbidden).description == "only light")
        }
    }

    @Suite
    struct `Color Properties - Keywords` {
        @Test func `color interpolation writes its keywords`() {
            #expect(W3C.CSS.ColorInterpolation.auto.description == "auto")
            #expect(W3C.CSS.ColorInterpolation.sRGB.description == "sRGB")
            #expect(W3C.CSS.ColorInterpolation.linearRGB.description == "linearRGB")
        }

        @Test func `flood and lighting color write their color`() {
            #expect(W3C.CSS.FloodColor.currentColor.description == "currentColor")
            #expect(W3C.CSS.FloodColor.red.description == "red")
            #expect(W3C.CSS.LightingColor.blue.description == "blue")
        }

        @Test func `appearance writes its keywords`() {
            #expect(W3C.CSS.Appearance.none.description == "none")
            #expect(W3C.CSS.Appearance.auto.description == "auto")
            #expect(W3C.CSS.Appearance.menulistButton.description == "menulist-button")
            #expect(W3C.CSS.Appearance.textfield.description == "textfield")
        }
    }

    @Suite
    struct `Color Properties - Color Profile` {
        @Test func `a color profile rule holds its name and descriptors`() {
            let profile = W3C.CSS.ColorProfile.deviceCMYK
                .src("fogra39.icc")
                .renderingIntent(.relativeColorimetric)
            #expect(profile.prelude == "device-cmyk")
            #expect(profile.description.contains("@color-profile device-cmyk"))
            #expect(profile.description.contains("rendering-intent: relative-colorimetric"))
            #expect(profile.description.contains("fogra39.icc"))
        }
    }
}
