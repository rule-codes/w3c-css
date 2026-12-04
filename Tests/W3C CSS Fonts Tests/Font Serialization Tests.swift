import Testing
import W3C_CSS_Fonts
import W3C_CSS_Shared

extension W3C.CSS.FontFamily {
    @Suite struct Serialization {
        @Test func `a family name that is not one identifier is an escaped string`() {
            #expect(W3C.CSS.FontFamily.Family.specific("Inter").description == "Inter")
            #expect(W3C.CSS.FontFamily.Family.specific("Open Sans").description == #""Open Sans""#)
            #expect(W3C.CSS.FontFamily.Family.specific(#"My "Font""#).description == #""My \"Font\"""#)
        }

        @Test func `settings keep the order written`() {
            let features = W3C.CSS.FontFeatureSettings(["tnum": 1, "liga": 0, "kern": 1, "smcp": 1, "zero": 1])
            #expect(features.description == #""tnum" 1, "liga" 0, "kern" 1, "smcp" 1, "zero" 1"#)
            let axes = W3C.CSS.FontVariationSettings(["wght": 400, "wdth": 75, "opsz": 12, "slnt": -5])
            #expect(axes.description == #""wght" 400, "wdth" 75, "opsz" 12, "slnt" -5"#)
        }

        @Test func `variant options keep the order written`() {
            #expect(W3C.CSS.FontVariantNumeric.options([.tabularNums, .slashedZero, .ordinal]).description == "tabular-nums slashed-zero ordinal")
        }
    }
}
