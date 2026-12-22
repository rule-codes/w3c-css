import Testing
import W3C_CSS
import W3C_CSS_Compositing

@Suite struct `Compositing CSS Text Tests` {
    @Test func `isolation is auto or isolate`() {
        let values: [W3C.CSS.Compositing.Isolation] = [.auto, .isolate, .global(.unset)]

        #expect(values.map(\.description) == ["auto", "isolate", "unset"])
    }

    @Test func `mix-blend-mode writes its keywords`() {
        let values: [W3C.CSS.Compositing.MixBlendMode] = [
            .normal, .multiply, .screen, .overlay, .darken, .lighten,
            .colorDodge, .colorBurn, .hardLight, .softLight, .difference, .exclusion,
            .hue, .saturation, .color, .luminosity, .plusDarker, .plusLighter,
            .global(.inherit),
        ]

        #expect(
            values.map(\.description) == [
                "normal", "multiply", "screen", "overlay", "darken", "lighten",
                "color-dodge", "color-burn", "hard-light", "soft-light", "difference", "exclusion",
                "hue", "saturation", "color", "luminosity", "plus-darker", "plus-lighter",
                "inherit",
            ]
        )
    }

    @Test func `a blend mode is a mix-blend-mode of the same keyword`() {
        let modes: [W3C.Compositing.BlendMode] = [
            .normal, .multiply, .screen, .overlay, .darken, .lighten,
            .colorDodge, .colorBurn, .hardLight, .softLight, .difference, .exclusion,
            .hue, .saturation, .color, .luminosity,
        ]
        let text = modes.map { W3C.CSS.Compositing.MixBlendMode($0).description }

        #expect(
            text == [
                "normal", "multiply", "screen", "overlay", "darken", "lighten",
                "color-dodge", "color-burn", "hard-light", "soft-light", "difference", "exclusion",
                "hue", "saturation", "color", "luminosity",
            ]
        )
    }
}
