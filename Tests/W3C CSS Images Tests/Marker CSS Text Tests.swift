import Testing
import W3C_CSS
import W3C_CSS_Images

@Suite struct `Marker CSS Text Tests` {
    @Test func `the shorthand takes one marker`() {
        let file = W3C.CSSOM.Url("shapes.svg")
        #expect(W3C.CSS.Marker.none.description == "none")
        #expect(W3C.CSS.Marker.all(.url(W3C.CSSOM.Url("#dot"))).description == ##"url("#dot")"##)
        #expect(W3C.CSS.Marker.reference(id: "arrow").description == ##"url("#arrow")"##)
        #expect(W3C.CSS.Marker.externalReference(file: file, id: "arrow").description == ##"url("shapes.svg#arrow")"##)
        #expect(W3C.CSS.Marker.global(.inherit).description == "inherit")
    }

    @Test func `each position takes a marker`() {
        let file = W3C.CSSOM.Url("shapes.svg")

        #expect(W3C.CSS.MarkerStart.none.description == "none")
        #expect(W3C.CSS.MarkerStart.reference(id: "a").description == ##"url("#a")"##)
        #expect(W3C.CSS.MarkerStart.externalReference(file: file, id: "a").description == ##"url("shapes.svg#a")"##)
        #expect(W3C.CSS.MarkerStart.global(.inherit).description == "inherit")

        #expect(W3C.CSS.MarkerMid.none.description == "none")
        #expect(W3C.CSS.MarkerMid.reference(id: "b").description == ##"url("#b")"##)
        #expect(W3C.CSS.MarkerMid.externalReference(file: file, id: "b").description == ##"url("shapes.svg#b")"##)
        #expect(W3C.CSS.MarkerMid.global(.unset).description == "unset")

        #expect(W3C.CSS.MarkerEnd.none.description == "none")
        #expect(W3C.CSS.MarkerEnd.reference(id: "c").description == ##"url("#c")"##)
        #expect(W3C.CSS.MarkerEnd.externalReference(file: file, id: "c").description == ##"url("shapes.svg#c")"##)
        #expect(W3C.CSS.MarkerEnd.global(.initial).description == "initial")
    }
}
