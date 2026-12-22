import Testing
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Values

@Suite struct `Border image property Tests` {
    @Test func `border-image-slice writes one to four offsets and fill`() {
        typealias Slice = W3C.CSS.BorderImageSlice
        #expect(Slice.property == "border-image-slice")
        #expect(
            [
                Slice.number(30), .percentage(50, middle: .fill), Slice(.number(1), .number(2)),
                Slice(.number(1), .number(2), .number(3)), Slice(.number(1), .number(2), .number(3), .number(4), middle: .fill),
                .global(.inherit),
            ].map(\.description) == ["30", "50% fill", "1 2", "1 2 3", "1 2 3 4 fill", "inherit"]
        )
    }

    @Test func `border-image-width writes one to four widths`() {
        typealias Width = W3C.CSS.BorderImageWidth
        #expect(Width.property == "border-image-width")
        #expect(
            [
                Width.auto, .default, .number(2), .lengthPercentage(.length(.px(3))), Width(.auto, .number(2)),
                Width(.number(1), .number(2), .number(3)), Width(.number(1), .number(2), .number(3), .auto), .global(.inherit),
            ].map(\.description) == ["auto", "1", "2", "3px", "auto 2", "1 2 3", "1 2 3 auto", "inherit"]
        )
    }

    @Test func `border-image-outset writes one to four outsets`() {
        typealias Outset = W3C.CSS.BorderImageOutset
        #expect(Outset.property == "border-image-outset")
        #expect(
            [
                Outset.number(1), .length(.px(3)), Outset(.number(1), .length(.px(2))),
                Outset(.number(1), .number(2), .number(3)), Outset(.number(1), .number(2), .number(3), .number(4)),
                .global(.inherit),
            ].map(\.description) == ["1", "3px", "1 2px", "1 2 3", "1 2 3 4", "inherit"]
        )
    }

    @Test func `border-image-repeat writes one or two keywords`() {
        typealias Repeat = W3C.CSS.BorderImageRepeat
        #expect(Repeat.property == "border-image-repeat")
        #expect(
            [Repeat.default, .stretch, .repeat, .round, .space, Repeat(.round, .space), .global(.inherit)].map(\.description)
                == ["stretch", "stretch", "repeat", "round", "space", "round space", "inherit"]
        )
    }

    @Test func `border-image writes its source, slices, and after slashes the width and outset`() {
        typealias Image = W3C.CSS.BorderImage
        #expect(Image.property == "border-image")
        #expect(Image(source: .none, slice: .slice(30)).description == "none 30")
        #expect(Image(source: .none, slice: .percentage(50), width: .number(2), repeat: .init(.round)).description == "none 50% / 2 round")
        #expect(
            Image(.none, .init(.number(1), .number(2), .number(3), .number(4), fill: true), nil, .number(1), .init(.stretch, .space))
                .description == "none 1 2 3 4 fill / / 1 stretch space"
        )
        #expect(
            Image(
                .none,
                .slice(30),
                .init(.auto, .number(2), .lengthPercentage(.length(.px(3))), .auto),
                .init(.length(.px(1)), .number(2), .number(3), .number(4)),
                .init(.repeat)
            ).description == "none 30 / auto 2 3px auto / 1px 2 3 4 repeat"
        )
        #expect(Image.global(.inherit).description == "inherit")
    }

    @Test func `border-image writes a gradient source with its direction and stops`() {
        typealias Image = W3C.CSS.BorderImage
        func text(_ source: Image.Source) -> String {
            Image(source: source, slice: .slice(1)).description
        }
        #expect(text(.linearGradient(["red", "blue"], "45deg")) == "linear-gradient(45deg, red, blue) 1")
        #expect(text(.linearGradient(["red"], nil)) == "linear-gradient(red) 1")
        #expect(text(.radialGradient(["red"], "center")) == "radial-gradient(center, red) 1")
        #expect(text(.radialGradient(["red"], nil)) == "radial-gradient(red) 1")
        #expect(text(.repeatingLinearGradient(["red"], "45deg")) == "repeating-linear-gradient(45deg, red) 1")
        #expect(text(.repeatingLinearGradient(["red"], nil)) == "repeating-linear-gradient(red) 1")
        #expect(text(.repeatingRadialGradient(["red"], "top")) == "repeating-radial-gradient(top, red) 1")
        #expect(text(.repeatingRadialGradient(["red"], nil)) == "repeating-radial-gradient(red) 1")
    }

    @Test func `border-color writes one to four colors`() {
        typealias Color = W3C.CSS.BorderColor
        let red = W3C.CSS.Color.named(.red)
        let blue = W3C.CSS.Color.named(.blue)
        #expect(Color.property == "border-color")
        #expect(
            [Color.color(red), Color(blue), Color(red, blue), Color(red, blue, red), Color(red, blue, red, blue), .global(.inherit)]
                .map(\.description) == ["red", "blue", "red blue", "red blue red", "red blue red blue", "inherit"]
        )
    }

    @Test func `border-style writes one to four line styles`() {
        typealias Style = W3C.CSS.BorderStyle
        #expect(Style.property == "border-style")
        #expect(
            [Style.default, .none, .hidden, .solid, .dotted, .dashed, .double, .groove, .ridge, .inset, .outset].map(\.description)
                == ["none", "none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset"]
        )
        #expect(
            [Style(.solid, .dashed), Style(.solid, .dashed, .dotted), Style(.solid, .dashed, .dotted, .none), .global(.inherit)]
                .map(\.description) == ["solid dashed", "solid dashed dotted", "solid dashed dotted none", "inherit"]
        )
    }

    @Test func `border-collapse and border-spacing write their values`() {
        #expect(W3C.CSS.BorderCollapse.property == "border-collapse")
        #expect(
            [W3C.CSS.BorderCollapse.default, .collapse, .global(.inherit)].map(\.description)
                == ["separate", "collapse", "inherit"]
        )
        typealias Spacing = W3C.CSS.BorderSpacing
        #expect(Spacing.property == "border-spacing")
        #expect(
            [Spacing.default, .length(.px(2)), Spacing(.px(1), .px(2)), Spacing(.px(3)), .global(.inherit)].map(\.description)
                == ["0px", "2px", "1px 2px", "3px", "inherit"]
        )
    }

    @Test func `border-radius writes the shortest form of its corners`() {
        typealias Radius = W3C.CSS.BorderRadius
        let one = W3C.CSS.LengthPercentage.length(.px(1))
        let two = W3C.CSS.LengthPercentage.length(.px(2))
        let three = W3C.CSS.LengthPercentage.length(.px(3))
        let four = W3C.CSS.LengthPercentage.length(.px(4))
        #expect(Radius.property == "border-radius")
        #expect(
            [
                Radius(radius: one), Radius([]), Radius([one]), Radius([one, two]), Radius([one, two, three]),
                Radius([one, two, three, four]), Radius([one, two, three, four, one]), Radius([one], [two]),
                Radius([one, two], []), .uniform(two), .lengthPercentage(three), .elliptical(one, two), .global(.inherit),
            ].map(\.description) == [
                "1px", "0px", "1px", "1px 2px", "1px 2px 3px", "1px 2px 3px 4px", "1px 2px 3px 4px", "1px / 2px",
                "1px 2px", "2px", "3px", "1px / 2px", "inherit",
            ]
        )
    }

    @Test func `the radii of a border-radius are expanded to four corners`() {
        typealias Values = W3C.CSS.BorderRadius.Values
        let one = W3C.CSS.LengthPercentage.length(.px(1))
        let two = W3C.CSS.LengthPercentage.length(.px(2))
        let three = W3C.CSS.LengthPercentage.length(.px(3))
        let zero = W3C.CSS.LengthPercentage.length(.px(0))
        #expect(Values(horizontal: []).horizontal == [zero, zero, zero, zero])
        #expect(Values(horizontal: [one]).horizontal == [one, one, one, one])
        #expect(Values(horizontal: [one, two]).horizontal == [one, two, one, two])
        #expect(Values(horizontal: [one, two, three]).horizontal == [one, two, three, two])
        #expect(Values(horizontal: [one, two, three, zero]).horizontal == [one, two, three, zero])
        #expect(Values(horizontal: [one, two, three, zero, one]).horizontal == [one, two, three, zero])
        #expect(Values(horizontal: [one], vertical: [two]).vertical == [two, two, two, two])
        #expect(Values(one, two).horizontal == [one, two, one, two])
        #expect(Values(one, two, three).horizontal == [one, two, three, two])
        #expect(Values(one, two, three, zero).horizontal == [one, two, three, zero])
        #expect(Values(horizontal: one, vertical: two).vertical == [two, two, two, two])
    }
}
