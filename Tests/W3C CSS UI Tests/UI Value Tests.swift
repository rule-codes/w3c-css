import Testing
import W3C
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Images
import W3C_CSS_Syntax
import W3C_CSS_UI
import W3C_CSS_Values

extension W3C.CSS {
    enum `UI Value Tests` {}
}

extension W3C.CSS.`UI Value Tests` {
    @Suite struct Keywords {
        @Test func `every cursor writes its keyword or its image and fallback`() {
            let keywords: [W3C.CSS.Cursor] = [
                .auto, .default, .none, .contextMenu, .help, .pointer, .progress, .wait, .cell, .crosshair, .text,
                .verticalText, .alias, .copy, .move, .noDrop, .notAllowed, .grab, .grabbing, .allScroll, .colResize,
                .rowResize, .nResize, .eResize, .sResize, .wResize, .neResize, .nwResize, .seResize, .swResize,
                .ewResize, .nsResize, .neswResize, .nwseResize, .zoomIn, .zoomOut,
            ]
            #expect(
                keywords.map(\.description).joined(separator: " ")
                    == "auto default none context-menu help pointer progress wait cell crosshair text vertical-text alias copy move no-drop not-allowed grab grabbing all-scroll col-resize row-resize n-resize e-resize s-resize w-resize ne-resize nw-resize se-resize sw-resize ew-resize ns-resize nesw-resize nwse-resize zoom-in zoom-out"
            )
            #expect(W3C.CSS.Cursor.url(url: "c.png", fallback: .pointer).description == #"url("c.png"), pointer"#)
            #expect(
                W3C.CSS.Cursor.urlWithCoordinates(url: "c.png", x: 1, y: 2).description == #"url("c.png") 1 2, auto"#
            )
            #expect(W3C.CSS.Cursor.global(.inherit).description == "inherit")
        }

        @Test func `form and table keywords`() {
            #expect(W3C.CSS.CaptionSide.bottom.description == "bottom")
            #expect(W3C.CSS.EmptyCells.hide.description == "hide")
            #expect(W3C.CSS.FieldSizing.content.description == "content")
            #expect(W3C.CSS.ForcedColorAdjust.preserveParentColor.description == "preserve-parent-color")
            #expect(W3C.CSS.ImeMode.disabled.description == "disabled")
            #expect(W3C.CSS.InterpolateSize.allowKeywords.description == "allow-keywords")
            #expect(W3C.CSS.PrintColorAdjust.economy.description == "economy")
            #expect(W3C.CSS.Resize.inline.description == "inline")
            #expect(W3C.CSS.TableLayout.fixed.description == "fixed")
            #expect(W3C.CSS.UserModify.readWritePlaintextOnly.description == "read-write-plaintext-only")
            #expect(W3C.CSS.UserSelect.all.description == "all")
            #expect(W3C.CSS.PointerEvents.boundingBox.description == "bounding-box")
            #expect(W3C.CSS.PointerEvents.visiblePainted.description == "visiblePainted")
        }

        @Test func `vendor keywords`() {
            #expect(W3C.CSS.MozFloatEdge.marginBox.description == "margin-box")
            #expect(W3C.CSS.MozForceBrokenImageIcon.on.description == "1")
            #expect(W3C.CSS.MozOrient.vertical.description == "vertical")
            #expect(W3C.CSS.MozUserFocus.ignore.description == "ignore")
            #expect(W3C.CSS.MozUserInput.none.description == "none")
            #expect(W3C.CSS.WebkitTextSecurity.square.description == "square")
            #expect(W3C.CSS.WebkitTouchCallout.default.description == "default")
            #expect(W3C.CSS.MozImageRegion.pxRect(top: 1, right: 2, bottom: 3, left: 4).description.hasPrefix("rect("))
        }

        @Test func `colors of carets, accents and text`() {
            #expect(W3C.CSS.AccentColor.auto.description == "auto")
            #expect(W3C.CSS.AccentColor.color(.named(.red)).description == "red")
            #expect(W3C.CSS.CaretColor.auto.description == "auto")
            #expect(W3C.CSS.CaretColor.color(.named(.red)).description == "red")
            #expect(W3C.CSS.WebkitTapHighlightColor.transparent.description == "transparent")
            #expect(W3C.CSS.WebkitTapHighlightColor.color(.named(.red)).description == "red")
            #expect(W3C.CSS.WebkitTextFillColor(.named(.red)).description == "red")
            #expect(W3C.CSS.WebkitTextFillColor.currentColor.description == "currentColor")
            #expect(W3C.CSS.WebkitTextStrokeColor(.named(.red)).description == "red")
            #expect(W3C.CSS.WebkitTextStrokeColor.currentColor.description == "currentColor")
        }

        @Test func `speaking mode, digits and punctuation`() {
            #expect(W3C.CSS.SpeakAs.normal.description == "normal")
            #expect(W3C.CSS.SpeakAs.spellOut.description == "spell-out")
            #expect(W3C.CSS.SpeakAs.digits.description == "digits")
            #expect(W3C.CSS.SpeakAs.literalPunctuation.description == "literal-punctuation")
            #expect(W3C.CSS.SpeakAs.noPunctuation.description == "no-punctuation")
            #expect(
                W3C.CSS.SpeakAs.options(.init(mode: .spellOut, digits: true, punctuation: .noPunctuation)).description
                    == "spell-out digits no-punctuation"
            )
        }

        @Test func `touch action values are joined with spaces`() {
            #expect(W3C.CSS.TouchAction.manipulation.description == "manipulation")
            #expect(W3C.CSS.TouchAction.combined(.panX, .pinchZoom).description == "pan-x pinch-zoom")
            #expect(W3C.CSS.TouchAction.combined([]).description == "auto")
        }
    }

    @Suite struct Outlines {
        @Test func `outline writes width, style and color`() {
            let red = W3C.CSS.OutlineColor.color(.named(.red))
            #expect(W3C.CSS.Outline.outline(nil, .solid).description == "solid")
            #expect(W3C.CSS.Outline.outline(nil, .solid, red).description == "solid red")
            #expect(W3C.CSS.Outline.outline(.thin, .solid, nil).description == "thin solid")
            #expect(W3C.CSS.Outline.outline(.thin, .solid, red).description == "thin solid red")
            #expect(W3C.CSS.Outline.solid(.thin, red).description == "thin solid red")
            #expect(W3C.CSS.Outline.dashed(.medium, red).description == "medium dashed red")
            #expect(W3C.CSS.Outline.dotted(.thick, red).description == "thick dotted red")
            #expect(W3C.CSS.Outline.double(1, red).description == "1px double red")
            #expect(W3C.CSS.OutlineColor.auto.description == "auto")
        }

        @Test func `outline widths and offsets are lengths`() {
            #expect((1.5 as W3C.CSS.OutlineWidth).description == "1.5px")
            #expect(W3C.CSS.OutlineStyle.groove.description == "groove")
            #expect(W3C.CSS.OutlineOffset.px(2).description == "2px")
            #expect(W3C.CSS.OutlineOffset.em(2).description == "2em")
            #expect(W3C.CSS.OutlineOffset.rem(2).description == "2rem")
            #expect((3 as W3C.CSS.OutlineOffset).description == "3px")
            #expect((1.5 as W3C.CSS.OutlineOffset).description == "1.5px")
        }
    }

    @Suite struct Webkit {
        @Test func `the old border-before lists width, style and color`() {
            #expect(W3C.CSS.WebkitBorderBefore.lineStyle(.solid).description == "solid")
            #expect(W3C.CSS.WebkitBorderBefore.thin(.solid).description == "thin solid")
            #expect(W3C.CSS.WebkitBorderBefore.medium(.dashed).description == "medium dashed")
            #expect(W3C.CSS.WebkitBorderBefore.thick(.dotted).description == "thick dotted")
            #expect(W3C.CSS.WebkitBorderBefore(color: .named(.red)).description == "red")
            #expect(W3C.CSS.WebkitBorderBefore().description == "none")
        }

        @Test func `a reflection names its side, offset and mask`() {
            #expect(W3C.CSS.WebkitBoxReflect.none.description == "none")
            #expect(W3C.CSS.WebkitBoxReflect.above().description == "above")
            #expect(W3C.CSS.WebkitBoxReflect.below(.px(2)).description == "below 2px")
            #expect(W3C.CSS.WebkitBoxReflect.left(.px(2), mask: .url("m.png")).description == #"left 2px url("m.png")"#)
            #expect(
                W3C.CSS.WebkitBoxReflect.right(mask: .gradient(.linearGradient(to: .right, colors: [.named(.red)]))).description
                    == "right linear-gradient(to right, red)"
            )
        }

        @Test func `text stroke width and color`() {
            #expect(W3C.CSS.WebkitTextStroke.width(.thin).description == "thin")
            #expect(W3C.CSS.WebkitTextStroke.color(.named(.red)).description == "red")
            #expect(W3C.CSS.WebkitTextStroke.stroke(.thick, .color(.named(.blue))).description == "thick blue")
            #expect(W3C.CSS.WebkitTextStroke.stroke(.length(.px(2)), .color(.named(.red))).description == "2px red")
            #expect(W3C.CSS.WebkitTextStroke.stroke().description == "initial")
            #expect(W3C.CSS.WebkitTextStrokeWidth(.px(2)).description == "2px")
            #expect(
                [W3C.CSS.WebkitTextStrokeWidth.thin, .medium, .thick].map(\.description) == ["thin", "medium", "thick"]
            )
        }

        @Test func `mask positions, repeats and composites join their lists with commas`() {
            #expect(W3C.CSS.WebkitMaskPositionX.values(.left, .right).description == "left, right")
            #expect(W3C.CSS.WebkitMaskPositionX.values([.center]).description == "center")
            #expect(W3C.CSS.WebkitMaskPositionY.values(.top, .bottom).description == "top, bottom")
            #expect(W3C.CSS.WebkitMaskPositionY.values([.center]).description == "center")
            #expect(W3C.CSS.WebkitMaskRepeatX.values(.repeat, .noRepeat).description == "repeat, no-repeat")
            #expect(W3C.CSS.WebkitMaskRepeatX.values([.space]).description == "space")
            #expect(W3C.CSS.WebkitMaskRepeatY.values(.repeat, .round).description == "repeat, round")
            #expect(W3C.CSS.WebkitMaskRepeatY.values([.noRepeat]).description == "no-repeat")
            #expect(W3C.CSS.WebkitMaskComposite(.sourceOver).description == "source-over")
            #expect(W3C.CSS.WebkitMaskComposite([.xor, .clear]).description == "xor, clear")
        }

        @Test func `the mask box image writes source, offsets and repeat`() {
            let url = W3C.CSS.WebkitMaskBoxImage.Source.url("m.png")
            #expect(W3C.CSS.WebkitMaskBoxImage.none.description == "none")
            #expect(W3C.CSS.WebkitMaskBoxImage.config(url).description == #"url("m.png")"#)
            #expect(
                W3C.CSS.WebkitMaskBoxImage.config(url, .init(.number(1)), .init(.stretch)).description
                    == #"url("m.png") 1 stretch"#
            )
            #expect(
                W3C.CSS.WebkitMaskBoxImage.config(
                    url,
                    .init(.number(1), .length(.px(2)), .percentage(3), .number(4)),
                    .init(.round, .space)
                ).description == #"url("m.png") 1 2px 3% 4 round space"#
            )
            #expect(
                W3C.CSS.WebkitMaskBoxImage.config(.gradient(.linearGradient(to: .right, colors: [.named(.red)])))
                    .description == "linear-gradient(to right, red)"
            )
        }
    }
}
