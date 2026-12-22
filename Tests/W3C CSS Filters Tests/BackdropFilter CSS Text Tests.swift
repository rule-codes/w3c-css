import Testing
import W3C_CSS
import W3C_CSS_Filters
import W3C_CSS_Values

@Suite struct `BackdropFilter CSS Text Tests` {
    @Test func `each filter function`() {
        #expect(W3C.CSS.BackdropFilter.blur(.px(2)).description == "blur(2px)")
        #expect(W3C.CSS.BackdropFilter.brightness(1.5).description == "brightness(1.5)")
        #expect(W3C.CSS.BackdropFilter.contrast(0.25).description == "contrast(25%)")
        #expect(W3C.CSS.BackdropFilter.grayscale(1).description == "grayscale(100%)")
        #expect(W3C.CSS.BackdropFilter.hueRotate(.degrees(90)).description == "hue-rotate(90deg)")
        #expect(W3C.CSS.BackdropFilter.invert(0).description == "invert(0%)")
        #expect(W3C.CSS.BackdropFilter.opacity(0.5).description == "opacity(50%)")
        #expect(W3C.CSS.BackdropFilter.saturate(2).description == "saturate(2)")
        #expect(W3C.CSS.BackdropFilter.sepia(0.75).description == "sepia(75%)")
        let shadow = W3C.CSS.BackdropFilter.dropShadow(offsetX: .px(1), offsetY: .px(2), blurRadius: .px(3), color: .named(.black))
        #expect(shadow.description == "drop-shadow(1px 2px 3px black)")
    }

    @Test func `several filters are space separated`() {
        let two = W3C.CSS.BackdropFilter.filters(.blur(.px(2)), .sepia(0.5))
        #expect(two.declaration.description == "backdrop-filter:blur(2px) sepia(50%)")
        let referenced = W3C.CSS.BackdropFilter.urlWithFilters(W3C.CSSOM.Url("f.svg#a"), [.blur(.px(1))])
        #expect(referenced.description == #"url("f.svg#a") blur(1px)"#)
        #expect(W3C.CSS.BackdropFilter.url(W3C.CSSOM.Url("f.svg#a")).description == #"url("f.svg#a")"#)
        #expect(W3C.CSS.BackdropFilter.none.description == "none")
    }

    @Test func `the filter property`() {
        #expect(W3C.CSS.Filter.none.description == "none")
        #expect(W3C.CSS.Filter.filter(.blur(.px(1))).description == "blur(1px)")
        #expect(W3C.CSS.Filter.filters([.blur(.px(1)), .invert(1)]).description == "blur(1px) invert(100%)")
        #expect(W3C.CSS.Filter.url(W3C.CSSOM.Url("f.svg#a")).description == #"url("f.svg#a")"#)
        #expect(W3C.CSS.Filter.global(.unset).description == "unset")
    }
}
