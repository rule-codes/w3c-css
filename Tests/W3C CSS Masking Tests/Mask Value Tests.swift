import Testing
import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Masking
import W3C_CSS_Values

extension W3C.CSS {
    enum `Mask Value Tests` {}
}

extension W3C.CSS.`Mask Value Tests` {
    @Suite struct Clipping {
        @Test func `a clip rectangle lists its four sides`() {
            #expect(W3C.CSS.Clip.auto.description == "auto")
            #expect(W3C.CSS.Clip.global(.inherit).description == "inherit")
            #expect(W3C.CSS.Clip.rect(top: 1, right: 2, bottom: 3, left: 4).description == "rect(1px, 2px, 3px, 4px)")
            #expect(
                W3C.CSS.Clip.rect(top: .auto, right: .length(.px(2)), bottom: .auto, left: .auto).description
                    == "rect(auto, 2px, auto, auto)"
            )
        }

        @Test func `basic shapes of a clip path are written as functions`() {
            let center = W3C.CSS.Point(x: .px(1), y: .px(2))
            #expect(W3C.CSS.ClipPath.circle(.px(5)).description == "circle(5px)")
            #expect(W3C.CSS.ClipPath.circle(radius: .px(5)).description == "circle(5px)")
            #expect(W3C.CSS.ClipPath.circle(.px(5), at: center).description == "circle(5px at 1px 2px)")
            #expect(W3C.CSS.ClipPath.ellipse(radiusX: .px(3), radiusY: .px(4)).description == "ellipse(3px 4px)")
            #expect(
                W3C.CSS.ClipPath.ellipse(radiusX: .px(3), radiusY: .px(4), center: center).description
                    == "ellipse(3px 4px at 1px 2px)"
            )
            #expect(
                W3C.CSS.ClipPath.inset(top: .px(1), right: .px(2), bottom: .px(3), left: .px(4)).description
                    == "inset(1px 2px 3px 4px)"
            )
            #expect(W3C.CSS.ClipPath.inset(all: .px(1), borderRadius: .px(2)).description == "inset(1px 1px 1px 1px) round 2px")
            #expect(W3C.CSS.ClipPath.polygon(points: [center, center]).description == "polygon(1px 2px, 1px 2px)")
        }

        @Test func `a clip path writes its keywords, a url and free text`() {
            #expect(W3C.CSS.ClipPath.none.description == "none")
            #expect(W3C.CSS.ClipPath.url("c.svg").description == #"url("c.svg")"#)
            #expect(W3C.CSS.ClipPath("fill-box").description == "fill-box")
            #expect(W3C.CSS.ClipPath.global(.initial).description == "initial")
            #expect(W3C.CSS.ClipRule.nonzero.description == "nonzero")
            #expect(W3C.CSS.ClipRule.evenodd.description == "evenodd")
            #expect(W3C.CSS.ClipRule.global(.unset).description == "unset")
        }
    }

    @Suite struct Shaping {
        @Test func `a shape outside is a box, a shape or both`() {
            #expect(W3C.CSS.ShapeOutside.none.description == "none")
            #expect(W3C.CSS.ShapeOutside.box(.marginBox).description == "margin-box")
            #expect(W3C.CSS.ShapeOutside.circle(radius: .px(5)).description == "circle(5px)")
            #expect(W3C.CSS.ShapeOutside.circle(radius: .px(5), box: .borderBox).description == "circle(5px) border-box")
            #expect(W3C.CSS.ShapeOutside.ellipse(radiusX: .px(1), radiusY: .px(2)).description == "ellipse(1px 2px)")
            #expect(
                W3C.CSS.ShapeOutside.ellipse(radiusX: .px(1), radiusY: .px(2), box: .contentBox).description
                    == "ellipse(1px 2px) content-box"
            )
            #expect(W3C.CSS.ShapeOutside.polygon([(0, 0), (100, 50)]).description == "polygon(0% 0%, 100% 50%)")
            #expect(
                W3C.CSS.ShapeOutside.polygon([(0, 0)], box: .paddingBox).description == "polygon(0% 0%) padding-box"
            )
            #expect(W3C.CSS.ShapeOutside.image(url: "s.png").description == #"url("s.png")"#)
            #expect(W3C.CSS.ShapeOutside.global(.revert).description == "revert")
        }

        @Test func `a threshold is clamped to zero through one and a margin is a length`() {
            #expect(W3C.CSS.ShapeImageThreshold.alpha(0.5).description == "0.5")
            #expect(W3C.CSS.ShapeImageThreshold.alpha(2).description == "1.0")
            #expect(W3C.CSS.ShapeImageThreshold.alpha(-1).description == "0.0")
            #expect(W3C.CSS.ShapeImageThreshold.global(.inherit).description == "inherit")
            #expect(W3C.CSS.ShapeMargin.lengthPercentage(.px(3)).description == "3px")
            #expect(W3C.CSS.ShapeMargin.global(.inherit).description == "inherit")
        }
    }

    @Suite struct Keywords {
        @Test func `mask keyword properties and their lists`() {
            #expect(
                [W3C.CSS.MaskClip.borderBox, .paddingBox, .contentBox, .marginBox, .fillBox, .strokeBox, .viewBox, .noClip]
                    .map(\.description)
                    == ["border-box", "padding-box", "content-box", "margin-box", "fill-box", "stroke-box", "view-box", "no-clip"]
            )
            #expect(W3C.CSS.MaskClip.values(.borderBox) == .borderBox)
            #expect(W3C.CSS.MaskClip.values(.borderBox, .noClip).description == "border-box, no-clip")
            #expect(W3C.CSS.MaskClip.global(.inherit).description == "inherit")

            #expect(W3C.CSS.MaskComposite.values(.add) == .add)
            #expect(W3C.CSS.MaskComposite.values(.subtract) == .subtract)
            #expect(W3C.CSS.MaskComposite.values(.intersect) == .intersect)
            #expect(W3C.CSS.MaskComposite.values(.exclude) == .exclude)
            #expect(W3C.CSS.MaskComposite.values(.add, .exclude).description == "add, exclude")
            #expect(
                [W3C.CSS.MaskComposite.add, .subtract, .intersect, .exclude, .global(.unset)].map(\.description)
                    == ["add", "subtract", "intersect", "exclude", "unset"]
            )

            #expect(W3C.CSS.MaskMode.values(.alpha) == .alpha)
            #expect(W3C.CSS.MaskMode.values(.luminance) == .luminance)
            #expect(W3C.CSS.MaskMode.values(.matchSource) == .matchSource)
            #expect(W3C.CSS.MaskMode.values(.alpha, .matchSource).description == "alpha, match-source")
            #expect(
                [W3C.CSS.MaskMode.alpha, .luminance, .matchSource, .global(.unset)].map(\.description)
                    == ["alpha", "luminance", "match-source", "unset"]
            )

            #expect(W3C.CSS.MaskType.luminance.description == "luminance")
            #expect(W3C.CSS.MaskType.alpha.description == "alpha")
            #expect(W3C.CSS.MaskType.global(.inherit).description == "inherit")
        }

        @Test func `mask origin takes one keyword or a list`() {
            #expect(W3C.CSS.MaskOrigin.values(.borderBox) == .borderBox)
            #expect(W3C.CSS.MaskOrigin.values(.paddingBox) == .paddingBox)
            #expect(W3C.CSS.MaskOrigin.values(.contentBox) == .contentBox)
            #expect(W3C.CSS.MaskOrigin.values(.fillBox) == .fillBox)
            #expect(W3C.CSS.MaskOrigin.values(.strokeBox) == .strokeBox)
            #expect(W3C.CSS.MaskOrigin.values(.viewBox) == .viewBox)
            #expect(W3C.CSS.MaskOrigin.values(.borderBox, .viewBox).description == "border-box, view-box")
            #expect(
                [W3C.CSS.MaskOrigin.borderBox, .paddingBox, .contentBox, .fillBox, .strokeBox, .viewBox, .global(.inherit)]
                    .map(\.description)
                    == ["border-box", "padding-box", "content-box", "fill-box", "stroke-box", "view-box", "inherit"]
            )
        }

        @Test func `a repeat pair collapses to its one-word form`() {
            #expect(W3C.CSS.MaskRepeat(.repeat, .noRepeat).description == "repeat-x")
            #expect(W3C.CSS.MaskRepeat(.noRepeat, .repeat).description == "repeat-y")
            #expect(W3C.CSS.MaskRepeat(.space, .round).description == "space round")
            #expect(W3C.CSS.MaskRepeat.values(.repeatX) == .repeatX)
            #expect(W3C.CSS.MaskRepeat.values(.repeat, .noRepeat).description == "repeat, no-repeat")
            #expect(W3C.CSS.MaskRepeat.global(.inherit).description == "inherit")
        }

        @Test func `mask size writes lengths, pairs and lists`() {
            #expect(W3C.CSS.MaskSize.contain.description == "contain")
            #expect(W3C.CSS.MaskSize.cover.description == "cover")
            #expect(W3C.CSS.MaskSize.auto.description == "auto")
            #expect(W3C.CSS.MaskSize.autoSize.description == "auto auto")
            #expect(W3C.CSS.MaskSize.lengthPercentage(.px(4)).description == "4px")
            #expect(W3C.CSS.MaskSize.lengthPercentage(.percentage(50)).description == "50%")
            #expect(W3C.CSS.MaskSize.values(.cover) == .cover)
            #expect(W3C.CSS.MaskSize.values(.cover, .contain).description == "cover, contain")
            #expect(W3C.CSS.MaskSize.global(.inherit).description == "inherit")
        }

        @Test func `mask position takes one position or a list`() {
            #expect(W3C.CSS.MaskPosition.center.description == "center")
            #expect(W3C.CSS.MaskPosition.percentage(10, 20).description == "10% 20%")
            #expect(
                W3C.CSS.MaskPosition.offsets(.left, .px(1), .top, .px(2)).description == "left 1px top 2px"
            )
            #expect(W3C.CSS.MaskPosition.values(.center) == .center)
            #expect(W3C.CSS.MaskPosition.values(.center, .top).description == "center, top")
            #expect(W3C.CSS.MaskPosition.global(.inherit).description == "inherit")
        }

        @Test func `a mask image is one image or a list`() {
            #expect(W3C.CSS.MaskImage.none.description == "none")
            #expect(W3C.CSS.MaskImage.url("m.svg").description == #"url("m.svg")"#)
            #expect(W3C.CSS.MaskImage.linearGradient([.named(.red), .named(.blue)]).description == "linear-gradient(red, blue)")
            #expect(
                W3C.CSS.MaskImage.linearGradient(to: .right, stops: [.named(.red)]).description
                    == "linear-gradient(to right, red)"
            )
            #expect(W3C.CSS.MaskImage.radialGradient([.named(.red)]).description == "radial-gradient(red)")
            #expect(
                W3C.CSS.MaskImage.conicGradient(from: .deg(90), stops: [.named(.red)]).description
                    == "conic-gradient(from 90deg, red)"
            )
            #expect(
                W3C.CSS.MaskImage.gradientString(.linearGradient(to: .right, colors: [.named(.red)])).description
                    == "linear-gradient(to right, red)"
            )
            #expect(W3C.CSS.MaskImage.values(.url("a.svg")).description == #"url("a.svg")"#)
            #expect(W3C.CSS.MaskImage.values(.url("a.svg"), .url("b.svg")).description == #"url("a.svg"), url("b.svg")"#)
            #expect(W3C.CSS.MaskImage.global(.inherit).description == "inherit")
        }
    }

    @Suite struct Border {
        @Test func `border source, mode and repeat`() {
            #expect(W3C.CSS.MaskBorderSource.none.description == "none")
            #expect(W3C.CSS.MaskBorderSource.global(.inherit).description == "inherit")
            #expect(W3C.CSS.MaskBorderMode.alpha.description == "alpha")
            #expect(W3C.CSS.MaskBorderMode.luminance.description == "luminance")
            #expect(W3C.CSS.MaskBorderMode.global(.inherit).description == "inherit")
            #expect(W3C.CSS.MaskBorderRepeat(.round).description == "round")
            #expect(W3C.CSS.MaskBorderRepeat(.stretch, .space).description == "stretch space")
            #expect(W3C.CSS.MaskBorderRepeat.global(.inherit).description == "inherit")
        }

        @Test func `outset takes one to four values`() {
            let one = W3C.CSS.MaskBorderOutset.OutsetValue.number(1)
            let two = W3C.CSS.MaskBorderOutset.OutsetValue.length(.px(2))
            #expect(W3C.CSS.MaskBorderOutset(one).description == "1")
            #expect(W3C.CSS.MaskBorderOutset(one, two).description == "1 2px")
            #expect(W3C.CSS.MaskBorderOutset(one, two, one).description == "1 2px 1")
            #expect(W3C.CSS.MaskBorderOutset(one, two, one, two).description == "1 2px 1 2px")
            #expect(W3C.CSS.MaskBorderOutset.length(.px(3)).description == "3px")
            #expect(W3C.CSS.MaskBorderOutset.number(3).description == "3")
            #expect(W3C.CSS.MaskBorderOutset.global(.inherit).description == "inherit")
        }

        @Test func `slice takes one to four values and may fill the middle`() {
            let one = W3C.CSS.MaskBorderSlice.SliceValue.number(1)
            let half = W3C.CSS.MaskBorderSlice.SliceValue.percentage(50)
            #expect(W3C.CSS.MaskBorderSlice(one).description == "1")
            #expect(W3C.CSS.MaskBorderSlice(one, half).description == "1 50%")
            #expect(W3C.CSS.MaskBorderSlice(one, half, one, middle: .fill).description == "1 50% 1 fill")
            #expect(W3C.CSS.MaskBorderSlice(one, half, one, half).description == "1 50% 1 50%")
            #expect(W3C.CSS.MaskBorderSlice.number(2, middle: .fill).description == "2 fill")
            #expect(W3C.CSS.MaskBorderSlice.percentage(20).description == "20%")
            #expect(W3C.CSS.MaskBorderSlice.global(.inherit).description == "inherit")
        }

        @Test func `width takes one to four values`() {
            let one = W3C.CSS.MaskBorderWidth.WidthValue.number(1)
            let auto = W3C.CSS.MaskBorderWidth.WidthValue.auto
            #expect(W3C.CSS.MaskBorderWidth(one).description == "1")
            #expect(W3C.CSS.MaskBorderWidth(one, auto).description == "1 auto")
            #expect(W3C.CSS.MaskBorderWidth(one, auto, one).description == "1 auto 1")
            #expect(W3C.CSS.MaskBorderWidth(one, auto, one, auto).description == "1 auto 1 auto")
            #expect(W3C.CSS.MaskBorderWidth.px(2).description == "2px")
            #expect(W3C.CSS.MaskBorderWidth.percentage(5).description == "5%")
            #expect(W3C.CSS.MaskBorderWidth.number(4).description == "4")
            #expect(W3C.CSS.MaskBorderWidth.global(.inherit).description == "inherit")
        }

        @Test func `the shorthand places width and outset after slashes`() {
            let slice = W3C.CSS.MaskBorder.Slice(.number(1), .percentage(2), .number(3), .number(4), fill: true)
            let width = W3C.CSS.MaskBorder.Width(.auto, .number(2), .lengthPercentage(.px(3)), .auto)
            let outset = W3C.CSS.MaskBorder.Outset(.number(1), .length(.px(2)), .number(1), .number(1))
            #expect(
                W3C.CSS.MaskBorder(.url("b.png"), slice, width, outset, .init(.round, .space), .alpha).description
                    == #"url("b.png") 1 2% 3 4 fill / auto 2 3px auto / 1 2px 1 1 round space alpha"#
            )
            #expect(
                W3C.CSS.MaskBorder(source: .none, slice: .slice(5), width: .number(2), repeat: .init(.stretch), mode: .luminance)
                    .description
                    == "none 5 / 2 stretch luminance"
            )
            #expect(
                W3C.CSS.MaskBorder(.none, .percentage(10), nil, .number(2)).description == "none 10% / / 2"
            )
            #expect(W3C.CSS.MaskBorder(.none, .slice(1), .auto, .length(.px(1))).description == "none 1 / auto / 1px")
            #expect(
                W3C.CSS.MaskBorder(.gradient(.radialGradient(colors: [.named(.red)])), .init(.number(1)), .lengthPercentage(.px(1)))
                    .description
                    == "radial-gradient(red) 1 / 1px"
            )
            #expect(
                W3C.CSS.MaskBorder(.none, .slice(1), nil, nil, .init(.repeat), .global(.inherit)).description
                    == "none 1 repeat inherit"
            )
            #expect(W3C.CSS.MaskBorder.global(.inherit).description == "inherit")
        }
    }

    @Suite struct Shorthand {
        @Test func `every part of a mask layer is written in order`() {
            func text(_ configuration: W3C.CSS.Mask.Configuration) -> String {
                configuration.description
            }
            let reference = W3C.CSS.Mask.Reference.image(.url("m.svg"))
            #expect(
                text(.init(reference, position: .keywords(.left, .top), size: .cover, repeat: .repeatX, clip: .noClip, origin: .borderBox, composite: .add, mode: .alpha))
                    == #"url("m.svg") alpha left top / cover repeat-x border-box no-clip add"#
            )
            #expect(
                text(.init(reference, position: .custom(.px(1), .px(2)), repeat: .repeatY, clip: .contentBox, origin: .contentBox, composite: .subtract, mode: .luminance))
                    == #"url("m.svg") luminance 1px 2px repeat-y content-box subtract"#
            )
            #expect(
                text(.init(reference, size: .auto, repeat: .space, origin: .paddingBox, composite: .intersect, mode: .matchSource))
                    == #"url("m.svg") match-source 0% 0% / auto space padding-box intersect"#
            )
            #expect(
                text(.init(reference, size: .dimensions(.px(1), .px(2)), repeat: .round, clip: .marginBox, composite: .exclude))
                    == #"url("m.svg") 0% 0% / 1px 2px round margin-box exclude"#
            )
            #expect(text(.init(reference, repeat: .repeat, clip: .fillBox)) == #"url("m.svg") repeat fill-box"#)
            #expect(
                text(.init(reference, repeat: .horizontalVertical(.space, .round), clip: .strokeBox, origin: .viewBox))
                    == #"url("m.svg") space round view-box stroke-box"#
            )
            #expect(
                [W3C.CSS.Mask.Position.top, .bottom, .left, .right].map { text(.init(reference, position: $0)) }
                    == ["top", "bottom", "left", "right"].map { #"url("m.svg") \#($0)"# }
            )
        }
    }
}
