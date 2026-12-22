import Testing
import W3C_CSS
import W3C_CSS_Text
import W3C_CSS_Values

extension W3C.CSS {
    enum `Text Value Tests` {}
}

extension W3C.CSS.`Text Value Tests` {
    @Suite struct Keywords {
        @Test func `alignment and wrapping keywords`() {
            #expect(W3C.CSS.TextAlign.justifyAll.description == "justify-all")
            #expect(W3C.CSS.TextAlign.matchParent.description == "match-parent")
            #expect(W3C.CSS.TextAlignLast.auto.description == "auto")
            #expect(W3C.CSS.TextAnchor.middle.description == "middle")
            #expect(W3C.CSS.TextJustify.interCharacter.description == "inter-character")
            #expect(W3C.CSS.TextOrientation.sidewaysRight.description == "sideways-right")
            #expect(W3C.CSS.TextOverflow.ellipsis.description == "ellipsis")
            #expect(W3C.CSS.TextOverflow.string("…").description == #""…""#)
            #expect(W3C.CSS.TextRendering.geometricPrecision.description == "geometricPrecision")
            #expect(W3C.CSS.TextTransform.fullSizeKana.description == "full-size-kana")
            #expect(W3C.CSS.TextWrap.balance.description == "balance")
            #expect(W3C.CSS.TextWrapMode.nowrap.description == "nowrap")
            #expect(W3C.CSS.TextWrapStyle.pretty.description == "pretty")
            #expect(W3C.CSS.WhiteSpace.breakSpaces.description == "break-spaces")
            #expect(W3C.CSS.WhiteSpaceCollapse.preserveBreaks.description == "preserve-breaks")
            #expect(W3C.CSS.WordBreak.autoPhrase.description == "auto-phrase")
            #expect(W3C.CSS.LineBreak.anywhere.description == "anywhere")
        }

        @Test func `ruby, math and punctuation keywords`() {
            #expect(W3C.CSS.RubyAlign.spaceBetween.description == "space-between")
            #expect(W3C.CSS.RubyPosition.alternateUnder.description == "alternate under")
            #expect(W3C.CSS.MathShift.compact.description == "compact")
            #expect(W3C.CSS.MathStyle.compact.description == "compact")
            #expect(W3C.CSS.PunctuationWrap.hangingAll.description == "hanging-all")
            #expect(W3C.CSS.MathDepth.zero.description == "0")
            #expect(W3C.CSS.MathDepth.increaseByOne.description == "add(1)")
            #expect(W3C.CSS.MathDepth.decreaseByOne.description == "add(-1)")
            #expect(W3C.CSS.MathDepth.autoAdd.description == "auto-add")
        }

        @Test func `hyphenation writes its keywords, strings and limits`() {
            #expect(W3C.CSS.Hyphens.manual.description == "manual")
            #expect(W3C.CSS.HyphenateCharacter.auto.description == "auto")
            #expect(W3C.CSS.HyphenateCharacter.string("-").description == #""-""#)
            #expect(W3C.CSS.HyphenateLimitChars.auto.description == "auto")
            #expect(W3C.CSS.HyphenateLimitChars.minimumWordLength(5).description == "5")
            #expect(W3C.CSS.HyphenateLimitChars.minimumWordLengthAndBefore(5, 2).description == "5 2")
            #expect(W3C.CSS.HyphenateLimitChars.all(5, 2, 3).description == "5 2 3")
            #expect(W3C.CSS.HyphenateLimitChars.mixed(wordLength: 5, before: .auto, after: .value(3)).description == "5 auto 3")
        }

        @Test func `spacing options are joined with spaces`() {
            #expect(W3C.CSS.TextSpacing(.trimStart, .trimEnd).description == "trim-start trim-end")
            #expect(W3C.CSS.TextSpacing([]).description == "normal")
            #expect(W3C.CSS.TextSpacing.auto.description == "auto")
            #expect(W3C.CSS.TextSpacing.japanese.description == "space-all")
            #expect(W3C.CSS.TextSpacing.chinese.description == "trim-start space-all")
            #expect(W3C.CSS.TextSpacing.modernJapanese.description == "trim-start space-first")
            #expect(W3C.CSS.TextSpacingTrim.spaceFirst.description == "space-first")
            #expect(W3C.CSS.TextAutospace([]).description == "none")
            #expect(W3C.CSS.TextAutospace(.punctuation).description == "punctuation")
            #expect(W3C.CSS.TextAutospace.ideographicLatinSpacing().description == "ideograph-alpha")
            #expect(
                W3C.CSS.TextAutospace.fullIdeographicSpacing().description
                    == "ideograph-alpha ideograph-numeric ideograph-parenthesis"
            )
            #expect(W3C.CSS.TextAutospace.maxSpacing().description == "all")
        }

        @Test func `hanging punctuation presets`() {
            #expect(W3C.CSS.HangingPunctuation([]).description == "none")
            #expect(W3C.CSS.HangingPunctuation(.first, .last).description == "first last")
            #expect(W3C.CSS.HangingPunctuation.first.description == "first")
            #expect(W3C.CSS.HangingPunctuation.last.description == "last")
            #expect(W3C.CSS.HangingPunctuation.allowEnd.description == "allow-end")
            #expect(W3C.CSS.HangingPunctuation.firstAndLast.description == "first last")
            #expect(W3C.CSS.HangingPunctuation.firstAndAllowEnd.description == "first allow-end")
            #expect(W3C.CSS.HangingPunctuation.all.description == "first last allow-end")
        }
    }

    @Suite struct Measures {
        @Test func `letter and word spacing take lengths`() {
            #expect(W3C.CSS.LetterSpacing.normal.description == "normal")
            #expect((2 as W3C.CSS.LetterSpacing).description == "2px")
            #expect((1.5 as W3C.CSS.LetterSpacing).description == "1.5px")
            #expect(W3C.CSS.LetterSpacing.zero.description == "0px")
            #expect(W3C.CSS.LetterSpacingEastAsian.length(.px(2)).description == "2px")
            #expect(W3C.CSS.WordSpacing.length(.px(2)).description == "2px")
            #expect(W3C.CSS.TextUnderlineOffset.lengthPercentage(.px(2)).description == "2px")
            #expect(W3C.CSS.TextUnderlineOffset.auto.description == "auto")
        }

        @Test func `line height, clamp and step`() {
            #expect(W3C.CSS.LineHeight.normal.description == "normal")
            #expect((1.5 as W3C.CSS.LineHeight).description == "1.5")
            #expect((2 as W3C.CSS.LineHeight).description == "2")
            #expect(W3C.CSS.LineHeight.multiple(-1).description == "0")
            #expect(W3C.CSS.LineClamp.none.description == "none")
            #expect((3 as W3C.CSS.LineClamp).description == "3")
            #expect(W3C.CSS.LineClamp.lines(0).description == "1")
            #expect((2 as W3C.CSS.LineHeightStep).description == "2px")
            #expect((2.5 as W3C.CSS.LineHeightStep).description == "2.5px")
        }

        @Test func `tab size, initial letter and combined digits`() {
            #expect((4 as W3C.CSS.TabSize).description == "4")
            #expect(W3C.CSS.TabSize.length(.px(8)).description == "8px")
            #expect(W3C.CSS.InitialLetter.normal.description == "normal")
            #expect(W3C.CSS.InitialLetter.drop(size: 3).description == "3.0")
            #expect(W3C.CSS.InitialLetter.raised(size: 3, sink: 1).description == "3.0 1")
            #expect(W3C.CSS.TextCombineUpright.all.description == "all")
            #expect((2 as W3C.CSS.TextCombineUpright).description == "digits 2")
            #expect(W3C.CSS.TextCombineUpright.digits2.description == "digits 2")
            #expect(W3C.CSS.TextCombineUpright.digits3.description == "digits 3")
            #expect(W3C.CSS.TextCombineUpright.digits4.description == "digits 4")
        }

        @Test func `indent keeps its keywords`() {
            #expect(W3C.CSS.TextIndent.zero.description == "0px")
            #expect(W3C.CSS.TextIndent.em(2, .hanging).description == "2em hanging")
            #expect(W3C.CSS.TextIndent.px(2, .eachLine).description == "2px each-line")
            #expect(W3C.CSS.TextIndent.percentage(5, [.hanging, .eachLine]).description == "5% hanging each-line")
            #expect(W3C.CSS.TextIndent.hanging(.px(1)).description == "1px hanging")
            #expect(W3C.CSS.TextIndent.eachLine(.px(1)).description == "1px each-line")
            #expect(W3C.CSS.TextIndent(value: .px(1)).description == "1px")
        }

        @Test func `kashida space and size adjust write percentages`() {
            #expect(W3C.CSS.TextKashidaSpace.off.description == "0%")
            #expect(W3C.CSS.TextKashidaSpace.normal.description == "50%")
            #expect(W3C.CSS.TextSizeAdjust.percentage(80).description == "80%")
            #expect(W3C.CSS.TextSizeAdjust.none.description == "none")
        }
    }

    @Suite struct Decoration {
        @Test func `text box trim and edge`() {
            #expect(W3C.CSS.TextBoxTrim.trimBoth.description == "trim-both")
            #expect(W3C.CSS.TextBox.normal.description == "normal")
            #expect(W3C.CSS.TextBox(.trimStart).description == "trim-start auto")
            #expect(W3C.CSS.TextBoxEdge(.text).description == "text")
            #expect(W3C.CSS.TextBoxEdge(.capAlphabetic).description == "cap alphabetic")
            #expect(W3C.CSS.TextBoxEdge.auto.description == "auto")
        }

        @Test func `text shadows are offsets, blur and color, joined with commas`() {
            let one = W3C.CSS.TextShadowValue(offsetX: .px(1), offsetY: .px(2))
            let two = W3C.CSS.TextShadowValue(offsetX: .px(1), offsetY: .px(2), blurRadius: .px(3), color: .named(.red))
            #expect(W3C.CSS.TextShadow(one).description == "1px 2px")
            #expect(W3C.CSS.TextShadow([]).description == "none")
            #expect(W3C.CSS.TextShadow(two).description == "1px 2px 3px red")
            #expect(W3C.CSS.TextShadow(one, two).description == "1px 2px, 1px 2px 3px red")
            #expect(W3C.CSS.TextShadow([one]).description == "1px 2px")
            #expect(W3C.CSS.TextShadow.shadow(offsetX: 1, offsetY: 2, blurRadius: 3).description == "1px 2px 3px")
        }

        @Test func `underline position takes one value or several`() {
            #expect(W3C.CSS.TextUnderlinePosition([]) == .auto)
            #expect(W3C.CSS.TextUnderlinePosition(.fromFont) == .fromFont)
            #expect(W3C.CSS.TextUnderlinePosition(.under, .left).description == "under left")
            #expect(
                [W3C.CSS.TextUnderlinePosition(.auto), .init(.under), .init(.left), .init(.right)].map(\.description)
                    == ["auto", "under", "left", "right"]
            )
        }

        @Test func `emphasis styles name fill and shape`() {
            #expect(
                [
                    W3C.CSS.TextEmphasisStyle.filledDot, .openDot, .filledCircle, .openCircle, .filledDoubleCircle,
                    .openDoubleCircle, .filledTriangle, .openTriangle, .filledSesame, .openSesame,
                ].map(\.description)
                    == [
                        "filled dot", "open dot", "filled circle", "open circle", "filled double-circle",
                        "open double-circle", "filled triangle", "open triangle", "filled sesame", "open sesame",
                    ]
            )
            #expect(W3C.CSS.TextEmphasisStyle.none.description == "none")
        }

        @Test func `the emphasis shorthand writes style then color`() {
            #expect(W3C.CSS.TextEmphasis.none.description == "none")
            #expect(W3C.CSS.TextEmphasis.filledDot().description == "filled dot")
            #expect(W3C.CSS.TextEmphasis.filledCircle(color: .currentColor).description == "filled circle currentColor")
            #expect(W3C.CSS.TextEmphasis.filledTriangle().description == "filled triangle")
            #expect(W3C.CSS.TextEmphasis.character("x").description == #""x""#)
            #expect(W3C.CSS.TextEmphasis(shape: .sesame, fill: .open).description == "open sesame")
            #expect(W3C.CSS.TextEmphasis(string: "y").description == #""y""#)
            #expect(W3C.CSS.TextEmphasis(style: .global(.inherit)) == .global(.inherit))
            #expect(W3C.CSS.TextEmphasis(style: .openDot, color: .color(.named(.red))).description == "open dot red")
        }

        @Test func `emphasis position`() {
            #expect(
                [
                    W3C.CSS.TextEmphasisPosition.overRight, .overLeft, .underRight, .underLeft, .over, .under, .auto,
                ].map(\.description)
                    == ["over right", "over left", "under right", "under left", "over", "under", "auto"]
            )
        }
    }
}
