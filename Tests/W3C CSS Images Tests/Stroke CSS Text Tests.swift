import Testing
import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Values

@Suite struct `Stroke CSS Text Tests` {
    @Test func `a dash array separates its dashes with commas`() {
        let numbers: [Double] = [5, 2.5]
        let lengths: [W3C.CSS.Length] = [.px(4), .em(1)]
        let percentages: [W3C.CSS.Percentage] = [W3C.CSS.Percentage(10), W3C.CSS.Percentage(5)]
        let mixed: [W3C.CSS.LengthPercentage] = [.length(.px(4)), .percentage(W3C.CSS.Percentage(10))]
        #expect(W3C.CSS.StrokeDasharray(numbers).description == "5, 2.5")
        #expect(W3C.CSS.StrokeDasharray(lengths).description == "4px, 1em")
        #expect(W3C.CSS.StrokeDasharray(percentages).description == "10%, 5%")
        #expect(W3C.CSS.StrokeDasharray(mixed).description == "4px, 10%")
        #expect(W3C.CSS.StrokeDasharray.none.description == "none")
        #expect(W3C.CSS.StrokeDasharray.global(.inherit).description == "inherit")
    }

    @Test func `offset and width take a unitless number or a length`() {
        let offset: W3C.CSS.StrokeDashoffset = 5
        let fraction: W3C.CSS.StrokeDashoffset = 2.5
        #expect(offset.description == "5")
        #expect(fraction.description == "2.5")
        #expect(W3C.CSS.StrokeDashoffset.length(.px(4)).description == "4px")
        #expect(W3C.CSS.StrokeDashoffset.global(.initial).description == "initial")

        let width: W3C.CSS.StrokeWidth = 2
        let thin: W3C.CSS.StrokeWidth = 0.5
        #expect(width.description == "2")
        #expect(thin.description == "0.5")
        #expect(W3C.CSS.StrokeWidth.length(.em(1)).description == "1em")
        #expect(W3C.CSS.StrokeWidth.global(.inherit).description == "inherit")
    }

    @Test func `a miter limit is a number`() {
        let limit: W3C.CSS.StrokeMiterlimit = 4
        let fraction: W3C.CSS.StrokeMiterlimit = 2.5
        #expect(limit.description == "4")
        #expect(fraction.description == "2.5")
        #expect(W3C.CSS.StrokeMiterlimit.limit(10).description == "10")
        #expect(W3C.CSS.StrokeMiterlimit.global(.unset).description == "unset")
    }

    @Test func `cap and join keywords`() {
        #expect(W3C.CSS.StrokeLinecap.butt.description == "butt")
        #expect(W3C.CSS.StrokeLinecap.round.description == "round")
        #expect(W3C.CSS.StrokeLinecap.square.description == "square")
        #expect(W3C.CSS.StrokeLinecap.global(.inherit).description == "inherit")
        #expect(W3C.CSS.StrokeLinejoin.miter.description == "miter")
        #expect(W3C.CSS.StrokeLinejoin.bevel.description == "bevel")
        #expect(W3C.CSS.StrokeLinejoin.round.description == "round")
        #expect(W3C.CSS.StrokeLinejoin.global(.inherit).description == "inherit")
    }
}
