import Testing
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Images
import W3C_CSS_Values

@Suite struct `Background property Tests` {
    let red = W3C.CSS.Color.named(.red)
    let ten = W3C.CSS.LengthPercentage.percentage(10)

    @Test func `background-attachment writes its keyword, and a list comma separated`() {
        typealias Attachment = W3C.CSS.BackgroundAttachment
        #expect(Attachment.property == "background-attachment")
        #expect(
            [Attachment.scroll, .fixed, .local, .values(.scroll), .values(.scroll, .fixed), .global(.inherit)].map(\.description)
                == ["scroll", "fixed", "local", "scroll", "scroll, fixed", "inherit"]
        )
    }

    @Test func `background-clip and background-origin write their boxes, and a list comma separated`() {
        typealias Clip = W3C.CSS.BackgroundClip
        typealias Origin = W3C.CSS.BackgroundOrigin
        #expect(Clip.property == "background-clip")
        #expect(Origin.property == "background-origin")
        #expect(
            [Clip.borderBox, .paddingBox, .contentBox, .text, .borderArea, .values(.text), .values(.text, .borderBox), .global(.inherit)]
                .map(\.description)
                == ["border-box", "padding-box", "content-box", "text", "border-area", "text", "text, border-box", "inherit"]
        )
        #expect(
            [Origin.borderBox, .paddingBox, .contentBox, .values(.contentBox), .values(.contentBox, .borderBox), .global(.inherit)]
                .map(\.description)
                == ["border-box", "padding-box", "content-box", "content-box", "content-box, border-box", "inherit"]
        )
    }

    @Test func `background-blend-mode writes one blend mode or a list`() {
        typealias Blend = W3C.CSS.BackgroundBlendMode
        #expect(Blend.property == "background-blend-mode")
        #expect(
            [Blend(.multiply), .values(.screen), .values(.multiply, .screen), .global(.inherit)].map(\.description)
                == ["multiply", "screen", "multiply, screen", "inherit"]
        )
    }

    @Test func `background-color writes its color`() {
        typealias Background = W3C.CSS.BackgroundColor
        #expect(Background.property == "background-color")
        #expect([Background(red), .global(.inherit)].map(\.description) == ["red", "inherit"])
    }

    @Test func `background-repeat writes the one-keyword form of a pair that has one`() {
        typealias Repeat = W3C.CSS.BackgroundRepeat
        #expect(Repeat.property == "background-repeat")
        #expect(
            [
                Repeat(.space), Repeat(.repeat, .noRepeat), Repeat(.noRepeat, .repeat), Repeat(.round, .space),
                Repeat([.init(.round)]), .values(.init(.round), .init(.space)), .global(.inherit),
            ].map(\.description) == ["space", "repeat-x", "repeat-y", "round space", "round", "round, space", "inherit"]
        )
    }

    @Test func `background-size writes its keyword, one length or two`() {
        typealias Size = W3C.CSS.BackgroundSize
        #expect(Size.property == "background-size")
        #expect(
            [
                Size.contain, .cover, .auto, .lengthPercentage(.length(.px(2))), .lengthPercentage(ten), .size(ten, ten),
                .values(.cover), .values(.cover, .auto), .global(.inherit),
            ].map(\.description) == ["contain", "cover", "auto", "2px", "10%", "10% 10%", "cover", "cover, auto", "inherit"]
        )
    }

    @Test func `background-position writes its positions comma separated`() {
        typealias Position = W3C.CSS.BackgroundPosition
        #expect(Position.property == "background-position")
        let tenPercent = Position.percentage(10, 10)
        #expect(tenPercent.description == "10% 10%")
        #expect(Position.offsets(.left, ten, .top, ten).description == "left 10% top 10%")
        #expect(Position(.values(.percentage(10), .percentage(10))).description == "10% 10%")
        let pair = Position.values(.values(.percentage(10), .percentage(10)), .values(.percentage(20), .percentage(20)))
        #expect(pair.description == "10% 10%, 20% 20%")
        #expect(Position([.values(.percentage(10), .percentage(10))]).description == "10% 10%")
    }

    @Test func `background-position-x and -y write a keyword, a length, or an offset from a keyword`() {
        typealias X = W3C.CSS.BackgroundPositionX
        typealias Y = W3C.CSS.BackgroundPositionY
        #expect(X.property == "background-position-x")
        #expect(Y.property == "background-position-y")
        #expect(
            [X.keyword(.left), .lengthPercentage(ten), .offset(.right, ten), .multiple([.keyword(.center), .keyword(.right)])]
                .map(\.description) == ["left", "10%", "right 10%", "center, right"]
        )
        #expect(
            [
                Y.keyword(.top), .lengthPercentage(ten), .offset(.bottom, ten), .values(.keyword(.center)),
                .values(.keyword(.center), .keyword(.bottom)), .global(.inherit),
            ]
            .map(\.description) == ["top", "10%", "bottom 10%", "center", "center, bottom", "inherit"]
        )
        #expect(X.global(.inherit).description == "inherit")
    }

    @Test func `background-image writes an image or a list of images`() {
        typealias Image = W3C.CSS.BackgroundImage
        #expect(Image.property == "background-image")
        #expect(Image.url("a.png").description == #"url("a.png")"#)
        #expect(Image(.url("a.png")).description == #"url("a.png")"#)
        #expect(Image.values(.url("a.png"), .url("b.png")).description == #"url("a.png"), url("b.png")"#)
        #expect(Image([.url("a.png")]).description == #"url("a.png")"#)
        #expect(Image.linearGradient(stops: [red, red]).description == "linear-gradient(red, red)")
        #expect(Image.linearGradient(to: .top, stops: [red, red]).description == "linear-gradient(to top, red, red)")
        #expect(Image.radialGradient(stops: [red, red]).description == "radial-gradient(red, red)")
        #expect(Image.conicGradient(from: .deg(45), stops: [red, red]).description == "conic-gradient(from 45deg, red, red)")
        #expect(Image.global(.inherit).description == "inherit")
    }

    @Test func `background writes its layers comma separated, each value in the shorthand's order`() {
        typealias Background = W3C.CSS.Background
        #expect(Background.property == "background")
        #expect(Background.none.description == "none")
        #expect(Background.layers([]).description == "none")
        #expect(Background.color(red).description == "red")
        #expect(Background.Layer().description == "none")
        #expect(Background.Layer.color(red).description == "red")
        #expect(Background.image("a.png").description == #"url("a.png")"#)
        #expect(
            Background.layers([.color(red), .image(.url("a.png"), size: .cover)]).description
                == #"red, url("a.png") 0% 0%/cover"#
        )
        let full = Background.Layer(
            image: .url("a.png"),
            position: .percentage(10, 10),
            size: .cover,
            repeat: .init(.space),
            attachment: .fixed,
            origin: .contentBox,
            clip: .text,
            color: red
        )
        #expect(Background.layer(full).description == #"url("a.png") 10% 10%/cover space fixed content-box text red"#)
        #expect(Background.global(.inherit).description == "inherit")
    }
}
