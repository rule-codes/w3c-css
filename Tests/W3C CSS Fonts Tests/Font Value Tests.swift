import Ordinal
import Testing
import W3C
import W3C_CSS
import W3C_CSS_Color
import W3C_CSS_Fonts
import W3C_CSS_Syntax
import W3C_CSS_Text
import W3C_CSS_Values

extension W3C.CSS {
    enum `Font Value Tests` {}
}

extension W3C.CSS.`Font Value Tests` {
    @Suite struct Faces {
        @Test func `every descriptor of a font face is set under its name`() {
            let face = W3C.CSS.FontFace()
                .fontWeight(.range(100, 900))
                .fontStyle(.oblique(10))
                .fontStretch(.condensed)
                .unicodeRange(["U+0000-00FF", "U+0131"])
                .fontFeatureSettings([("smcp", 1)])
                .fontVariationSettings([("wght", 400)])
                .ascentOverride(90)
                .descentOverride(20)
                .lineGapOverride(0)
                .sizeAdjust(110)
            #expect(
                face.description
                    == #"@font-face { font-weight: 100 900; font-style: oblique 10deg; font-stretch: condensed; unicode-range: U+0000-00FF, U+0131; font-feature-settings: "smcp" 1; font-variation-settings: "wght" 400; ascent-override: 90%; descent-override: 20%; line-gap-override: 0%; size-adjust: 110%; }"#
            )
        }

        @Test func `descriptor values of weight, style and stretch`() {
            #expect(W3C.CSS.FontFace.FontWeight.value(350).description == "350")
            #expect(W3C.CSS.FontFace.FontWeight.normal.description == "normal")
            #expect(W3C.CSS.FontFace.FontWeight.bold.description == "bold")
            #expect(W3C.CSS.FontFace.FontStyle.normal.description == "normal")
            #expect(W3C.CSS.FontFace.FontStyle.italic.description == "italic")
            #expect(W3C.CSS.FontFace.FontStyle.oblique().description == "oblique")
            #expect(W3C.CSS.FontFace.FontStyle.obliqueRange(5, 15).description == "oblique 5deg 15deg")
            #expect(
                [
                    W3C.CSS.FontFace.FontStretch.value(80), .range(75, 125), .normal, .ultraCondensed, .extraCondensed,
                    .semiCondensed, .semiExpanded, .expanded, .extraExpanded, .ultraExpanded,
                ].map(\.description)
                    == [
                        "80%", "75% 125%", "normal", "ultra-condensed", "extra-condensed", "semi-condensed",
                        "semi-expanded", "expanded", "extra-expanded", "ultra-expanded",
                    ]
            )
        }

        @Test func `feature value blocks take their names, and a repeated name is replaced`() {
            let values = W3C.CSS.FontFeatureValues(["A"])
                .stylistic(["one": 1])
                .stylistic(["one": 2, "two": 3])
                .annotation(["note": 4])
                .ornaments(["leaf": 5])
                .characterVariant(["pair": (6, 7), "single": (8, nil)])
            #expect(
                values.description
                    == "@font-feature-values \"A\" {\n  @stylistic { one: 2; two: 3; }\n  @annotation { note: 4; }\n  @ornaments { leaf: 5; }\n  @character-variant { pair: 6 7; single: 8; }\n}"
            )
        }

        @Test func `palette values name a base palette and override colors`() {
            let palette = W3C.CSS.FontPaletteValues("--cool").basePalette("dark").overrideColors([(0, .named(.red)), (1, .named(.blue))])
            #expect(palette.description == "@font-palette-values --cool { base-palette: dark; override-colors: 0 red, 1 blue; }")
            #expect(W3C.CSS.FontPaletteValues("--cool").overrideColors([]).description == "@font-palette-values --cool { }")
        }
    }

    @Suite struct Families {
        @Test func `family names are quoted only when they need it`() {
            #expect(W3C.CSS.FontFamily.specific("Inter", "My Font").description == #"Inter, "My Font""#)
            #expect(W3C.CSS.FontFamily.generic(.monospace).description == "monospace")
            #expect(
                W3C.CSS.FontFamily.withFallback(["Inter"], fallback: .sansSerif).description == "Inter, sans-serif"
            )
            #expect(W3C.CSS.FontFamily.family(.multiple([.specific("A"), .generic(.serif)])).description == "A, serif")
            #expect(W3C.CSS.FontFamily.global(.inherit).description == "inherit")
        }

        @Test func `the font shorthand writes style, weight and size before family`() {
            #expect(W3C.CSS.Font.system(size: .large).description == "large system-ui")
            #expect(W3C.CSS.Font.custom("Inter", size: .small).description == "small Inter")
            #expect(
                W3C.CSS.Font.style(.italic, .smallCaps, .bold, .serif, .medium, .multiple(2)).description
                    == "italic small-caps bold medium/2 serif"
            )
            #expect(W3C.CSS.Font.style(nil, nil, nil, nil, .medium, nil).description == "medium")
            #expect(
                W3C.CSS.Font.custom(.serif, .medium, weight: .bold, style: .italic).description == "italic bold medium serif"
            )
            #expect(
                [W3C.CSS.Font.caption, .icon, .menu, .messageBox, .smallCaption, .statusBar].map(\.description)
                    == ["caption", "icon", "menu", "message-box", "small-caption", "status-bar"]
            )
            #expect(W3C.CSS.Font.global(.inherit).description == "inherit")
        }
    }

    @Suite struct Settings {
        @Test func `feature settings quote their tags`() {
            #expect(W3C.CSS.FontFeatureSettings("liga", .off).description == #""liga" off"#)
            #expect(W3C.CSS.FontFeatureSettings(["kern": .on, "salt": nil]).description == #""kern" on, "salt""#)
            #expect(W3C.CSS.FontFeatureSettings(["ss01": 1]).description == #""ss01" 1"#)
            #expect(
                [
                    W3C.CSS.FontFeatureSettings.smallCaps(), .allSmallCaps(), .slashedZero(), .historical(),
                    .disableLigatures(), .tabularFigures(), .fractions(), .stylisticSet(3), .stylisticSet(12),
                    .stylisticSet(21),
                ].map(\.description)
                    == [
                        #""smcp""#, #""c2sc", "smcp""#, #""zero""#, #""hist""#, #""liga" off"#, #""tnum""#,
                        #""frac""#, #""ss03""#, #""ss12""#, "normal",
                    ]
            )
        }

        @Test func `variation settings name an axis and its value`() {
            #expect(W3C.CSS.FontVariationSettings("wght", 1.5).description == #""wght" 1.5"#)
            #expect(
                [
                    W3C.CSS.FontVariationSettings.weight(700), .width(80), .slant(-10), .italic(1), .opticalSize(12),
                ].map(\.description)
                    == [#""wght" 700"#, #""wdth" 80"#, #""slnt" -10"#, #""ital" 1"#, #""opsz" 12"#]
            )
        }

        @Test func `size, weight, style and stretch`() {
            #expect(W3C.CSS.FontSize.xxLarge.description == "xx-large")
            #expect(W3C.CSS.FontSize.larger.description == "larger")
            #expect(W3C.CSS.FontSize.math.description == "math")
            #expect(W3C.CSS.FontSize.lengthPercentage(.px(12)).description == "12px")
            #expect((400 as W3C.CSS.FontWeight).description == "400")
            #expect(W3C.CSS.FontWeight.lighter.description == "lighter")
            #expect(W3C.CSS.FontWeight.bolder.description == "bolder")
            #expect(W3C.CSS.FontWeight.number(5000).description == "1000")
            #expect(W3C.CSS.FontStyle.oblique.description == "oblique")
            #expect(W3C.CSS.FontStyle.obliqueAngle(10).description == "oblique 10.0deg")
            #expect(W3C.CSS.FontStretch.keyword(.semiExpanded).description == "semi-expanded")
            #expect(W3C.CSS.FontStretch.percentage(80).description == "80%")
            let width: W3C.CSS.Percentage = W3C.CSS.FontStretch.Keyword.condensed.percentage
            #expect(width.description == "75%")
        }

        @Test func `size adjust and smoothing`() {
            #expect(W3C.CSS.FontSizeAdjust.none.description == "none")
            #expect(W3C.CSS.FontSizeAdjust.value(0.5).description == "0.5")
            #expect(W3C.CSS.FontSizeAdjust.fromFont.description == "from-font")
            #expect(W3C.CSS.FontSizeAdjust.metric(.capHeight, .value(0.5)).description == "cap-height 0.5")
            #expect(W3C.CSS.FontSizeAdjust.metric(.exHeight, .fromFont).description == "ex-height from-font")
            #expect(W3C.CSS.FontSmooth.never.description == "never")
            #expect(W3C.CSS.FontSmooth.size(.px(2)).description == "2px")
            #expect(W3C.CSS.WebkitFontSmoothing.subpixelAntialiased.description == "subpixel-antialiased")
            #expect(W3C.CSS.MozOsxFontSmoothing.grayscale.description == "grayscale")
        }

        @Test func `language override and synthesis`() {
            #expect(
                [
                    W3C.CSS.FontLanguageOverride.english, .turkish, .korean, .danish, .japanese, .normal,
                ].map(\.description)
                    == [#""ENG""#, #""TRK""#, #""KOR""#, #""DAN""#, #""JAN""#, "normal"]
            )
            #expect(W3C.CSS.FontSynthesis.smallCaps.description == "small-caps")
            #expect(W3C.CSS.FontSynthesis.combination([.weight, .style]).description == "weight style")
            #expect(W3C.CSS.FontSynthesisPosition.none.description == "none")
            #expect(W3C.CSS.FontSynthesisSmallCaps.auto.description == "auto")
            #expect(W3C.CSS.FontSynthesisStyle.auto.description == "auto")
            #expect(W3C.CSS.FontSynthesisWeight.none.description == "none")
            #expect(W3C.CSS.FontKerning.normal.description == "normal")
            #expect(W3C.CSS.FontOpticalSizing.auto.description == "auto")
            #expect(W3C.CSS.FontPalette.custom("--cool").description == "--cool")
            #expect(W3C.CSS.FontPalette.light.description == "light")
        }
    }

    @Suite struct Variants {
        @Test func `variant keywords`() {
            #expect(W3C.CSS.FontVariant.smallCaps.description == "small-caps")
            #expect(W3C.CSS.FontVariant.combination([.stylistic("a"), .smallCaps]).description == "stylistic(a) small-caps")
            #expect(W3C.CSS.FontVariantCaps.titlingCaps.description == "titling-caps")
            #expect(W3C.CSS.FontVariantPosition.super.description == "super")
            #expect(W3C.CSS.FontVariantEmoji.unicode.description == "unicode")
            #expect(W3C.CSS.FontVariantAlternates.historicalForms.description == "historical-forms")
            #expect(
                [
                    W3C.CSS.FontVariantAlternates.stylistic("a"), .styleset("b"), .characterVariant("c"), .swash("d"),
                    .ornaments("e"), .annotation("f"),
                ].map(\.description)
                    == [
                        "stylistic(a)", "styleset(b)", "character-variant(c)", "swash(d)", "ornaments(e)", "annotation(f)",
                    ]
            )
            #expect(
                W3C.CSS.FontVariantAlternates.combination([
                    .historicalForms, .stylistic("a"), .styleset("b"), .characterVariant("c"), .swash("d"),
                    .ornaments("e"), .annotation("f"),
                ]).description
                    == "historical-forms stylistic(a) styleset(b) character-variant(c) swash(d) ornaments(e) annotation(f)"
            )
        }

        @Test func `every combined variant option writes its keyword`() {
            let options: [W3C.CSS.FontVariantOption] = [
                .commonLigatures, .noCommonLigatures, .discretionaryLigatures, .noDiscretionaryLigatures,
                .historicalLigatures, .noHistoricalLigatures, .contextual, .noContextual, .smallCaps, .allSmallCaps,
                .petiteCaps, .allPetiteCaps, .unicase, .titlingCaps, .historicalForms, .stylistic("a"), .styleset("b"),
                .characterVariant("c"), .swash("d"), .ornaments("e"), .annotation("f"), .liningNums, .oldstyleNums,
                .proportionalNums, .tabularNums, .diagonalFractions, .stackedFractions, .ordinal, .slashedZero, .jis78,
                .jis83, .jis90, .jis04, .simplified, .traditional, .fullWidth, .proportionalWidth, .ruby, .sub,
                .super, .text, .emoji, .unicode,
            ]
            #expect(
                W3C.CSS.FontVariant.combination(options).description
                    == "common-ligatures no-common-ligatures discretionary-ligatures no-discretionary-ligatures historical-ligatures no-historical-ligatures contextual no-contextual small-caps all-small-caps petite-caps all-petite-caps unicase titling-caps historical-forms stylistic(a) styleset(b) character-variant(c) swash(d) ornaments(e) annotation(f) lining-nums oldstyle-nums proportional-nums tabular-nums diagonal-fractions stacked-fractions ordinal slashed-zero jis78 jis83 jis90 jis04 simplified traditional full-width proportional-width ruby sub super text emoji unicode"
            )
        }

        @Test func `ligatures, numerals and East Asian forms`() {
            #expect(W3C.CSS.FontVariantLigatures([]).description == "normal")
            #expect(W3C.CSS.FontVariantLigatures(.contextual).description == "contextual")
            #expect(W3C.CSS.FontVariantLigatures.standard.description == "common-ligatures contextual")
            #expect(
                W3C.CSS.FontVariantLigatures.all.description
                    == "common-ligatures discretionary-ligatures historical-ligatures contextual"
            )
            #expect(
                W3C.CSS.FontVariantLigatures.disableAll.description
                    == "no-common-ligatures no-discretionary-ligatures no-historical-ligatures no-contextual"
            )
            #expect(
                W3C.CSS.FontVariantLigatures.historical.description
                    == "common-ligatures discretionary-ligatures historical-ligatures contextual"
            )
            #expect(W3C.CSS.FontVariantNumeric([]).description == "normal")
            #expect(W3C.CSS.FontVariantNumeric(.ordinal).description == "ordinal")
            #expect(W3C.CSS.FontVariantNumeric.financial.description == "lining-nums tabular-nums slashed-zero")
            #expect(W3C.CSS.FontVariantNumeric.traditional.description == "oldstyle-nums proportional-nums")
            #expect(W3C.CSS.FontVariantNumeric.modern.description == "lining-nums proportional-nums")
            #expect(W3C.CSS.FontVariantNumeric.fractions.description == "lining-nums diagonal-fractions")
            #expect(W3C.CSS.FontVariantNumeric.tabular.description == "tabular-nums lining-nums")
            #expect(W3C.CSS.FontVariantEastAsian([]).description == "normal")
            #expect(W3C.CSS.FontVariantEastAsian(.ruby).description == "ruby")
            #expect(W3C.CSS.FontVariantEastAsian.rubyTraditional.description == "ruby traditional")
            #expect(W3C.CSS.FontVariantEastAsian.rubySimplified.description == "ruby simplified")
            #expect(W3C.CSS.FontVariantEastAsian.fullWidthJis90.description == "full-width jis90")
            #expect(W3C.CSS.FontVariantEastAsian.rubyFullWidthJis04.description == "ruby full-width jis04")
        }
    }
}
