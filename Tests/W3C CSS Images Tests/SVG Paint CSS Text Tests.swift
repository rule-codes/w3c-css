import Testing
import W3C_CSS
import W3C_CSS_Color
import W3C_CSS_Images
import W3C_CSS_Values

@Suite struct `SVG Paint CSS Text Tests` {
    @Test func `fill and stroke take a paint`() {
        let gradient = W3C.CSSOM.Url("#g")
        #expect(W3C.CSS.Fill.none.description == "none")
        #expect(W3C.CSS.Fill.contextFill.description == "context-fill")
        #expect(W3C.CSS.Fill.contextStroke.description == "context-stroke")
        #expect(W3C.CSS.Fill.color(.named(.red)).description == "red")
        #expect(W3C.CSS.Fill.url(gradient).description == ##"url("#g")"##)
        #expect(W3C.CSS.Fill.urlWithFallback(url: gradient).description == ##"url("#g") none"##)
        #expect(W3C.CSS.Fill.global(.inherit).description == "inherit")

        #expect(W3C.CSS.Stroke.none.description == "none")
        #expect(W3C.CSS.Stroke.contextStroke.description == "context-stroke")
        #expect(W3C.CSS.Stroke.color(.named(.blue)).description == "blue")
        #expect(W3C.CSS.Stroke.url(gradient).description == ##"url("#g")"##)
        #expect(W3C.CSS.Stroke.urlWithFallback(url: gradient, fallback: .color(.named(.red))).description == ##"url("#g") red"##)
        #expect(W3C.CSS.Stroke.global(.unset).description == "unset")
    }

    @Test func `opacities are a number clamped to its range or a percentage`() {
        let half = W3C.CSS.Percentage(50)
        #expect(W3C.CSS.FillOpacity.number(.literal(0.5)).description == "0.5")
        #expect(W3C.CSS.FillOpacity.number(.literal(2)).description == "1")
        #expect(W3C.CSS.FillOpacity.percentage(half).description == "50%")
        #expect(W3C.CSS.FillOpacity.global(.inherit).description == "inherit")

        #expect(W3C.CSS.StrokeOpacity.opacity(0.25).description == "0.25")
        #expect(W3C.CSS.StrokeOpacity.opacity(1).description == "1")
        #expect(W3C.CSS.StrokeOpacity.opacity(-1).description == "0")
        #expect(W3C.CSS.StrokeOpacity.percent(50).description == "50%")
        #expect(W3C.CSS.StrokeOpacity.global(.initial).description == "initial")

        #expect(W3C.CSS.StopOpacity.opacity(0.75).description == "0.75")
        #expect(W3C.CSS.StopOpacity.opacity(1.5).description == "1")
        #expect(W3C.CSS.StopOpacity.opacity(0).description == "0")
        #expect(W3C.CSS.StopOpacity.percent(40).description == "40%")
        #expect(W3C.CSS.StopOpacity.global(.revert).description == "revert")
    }

    @Test func `a stop color is a color`() {
        #expect(W3C.CSS.StopColor.color(.named(.red)).description == "red")
        #expect(W3C.CSS.StopColor.global(.inherit).description == "inherit")
    }

    @Test(
        arguments: [
            (W3C.CSS.DominantBaseline.auto, "auto"),
            (.alphabetic, "alphabetic"),
            (.central, "central"),
            (.hanging, "hanging"),
            (.ideographic, "ideographic"),
            (.mathematical, "mathematical"),
            (.middle, "middle"),
            (.textBottom, "text-bottom"),
            (.textTop, "text-top"),
            (.global(.inherit), "inherit"),
        ] as [(W3C.CSS.DominantBaseline, String)]
    )
    func `dominant-baseline keywords`(value: W3C.CSS.DominantBaseline, text: String) {
        #expect(value.description == text)
    }

    @Test func `rendering keywords keep the spelling of the specification`() {
        #expect(W3C.CSS.FillRule.nonzero.description == "nonzero")
        #expect(W3C.CSS.FillRule.evenodd.description == "evenodd")
        #expect(W3C.CSS.FillRule.global(.inherit).description == "inherit")
        #expect(W3C.CSS.ShapeRendering.auto.description == "auto")
        #expect(W3C.CSS.ShapeRendering.crispEdges.description == "crispEdges")
        #expect(W3C.CSS.ShapeRendering.geometricPrecision.description == "geometricPrecision")
        #expect(W3C.CSS.ShapeRendering.optimizeSpeed.description == "optimizeSpeed")
        #expect(W3C.CSS.ShapeRendering.global(.unset).description == "unset")
        #expect(W3C.CSS.VectorEffect.none.description == "none")
        #expect(W3C.CSS.VectorEffect.nonScalingStroke.description == "non-scaling-stroke")
        #expect(W3C.CSS.VectorEffect.global(.inherit).description == "inherit")
    }
}
