import Ordinal
import Testing
import W3C_CSS_Fonts
import W3C_CSS_Shared
import W3C_CSS_Syntax

extension W3C.CSS.FontFace {
    @Suite struct Rules {
        @Test func `a font face keeps its descriptors in the order set, strings escaped`() {
            let face = W3C.CSS.FontFace().fontFamily("My \"Font\"").src([.local("Inter"), .url("a.woff2", format: "woff2")]).fontDisplay(.swap)
            #expect(face.description == #"@font-face { font-family: "My \"Font\""; src: local("Inter"), url("a.woff2") format("woff2"); font-display: swap; }"#)
        }

        @Test func `feature values keep every block and name in order`() {
            let values = W3C.CSS.FontFeatureValues("Font One").styleset(["nice": [12], "alt": [3, 4]]).swash(["fancy": 1])
            #expect(values.description == "@font-feature-values \"Font One\" {\n  @styleset { nice: 12; alt: 3 4; }\n  @swash { fancy: 1; }\n}")
        }

        @Test func `palette values keep earlier descriptors when more are set`() {
            let palette = W3C.CSS.FontPaletteValues("--warm").fontFamily("Bixa").basePalette(1)
            #expect(palette.description == #"@font-palette-values --warm { font-family: "Bixa"; base-palette: 1; }"#)
        }
    }
}
