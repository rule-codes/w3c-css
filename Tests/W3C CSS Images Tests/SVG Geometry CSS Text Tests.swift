import Testing
import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Values

@Suite struct `SVG Geometry CSS Text Tests` {
    @Test func `positions are a length, a percentage or a keyword`() {
        let half = W3C.CSS.Percentage(50)
        #expect(W3C.CSS.X.length(.px(10)).description == "10px")
        #expect(W3C.CSS.X.global(.inherit).description == "inherit")
        #expect(W3C.CSS.Y.percentage(half).description == "50%")
        #expect(W3C.CSS.Y.global(.unset).description == "unset")
        #expect(W3C.CSS.Cx.length(.em(2)).description == "2em")
        #expect(W3C.CSS.Cx.global(.initial).description == "initial")
        #expect(W3C.CSS.Cy.percentage(half).description == "50%")
        #expect(W3C.CSS.Cy.global(.revert).description == "revert")
    }

    @Test func `radii are a length, a percentage or auto`() {
        let quarter = W3C.CSS.Percentage(25)
        #expect(W3C.CSS.R.length(.px(5)).description == "5px")
        #expect(W3C.CSS.R.global(.revertLayer).description == "revert-layer")
        #expect(W3C.CSS.Rx.length(.px(4)).description == "4px")
        #expect(W3C.CSS.Rx.percentage(quarter).description == "25%")
        #expect(W3C.CSS.Rx.auto.description == "auto")
        #expect(W3C.CSS.Rx.global(.inherit).description == "inherit")
        #expect(W3C.CSS.Ry.length(.px(2.5)).description == "2.5px")
        #expect(W3C.CSS.Ry.auto.description == "auto")
        #expect(W3C.CSS.Ry.global(.inherit).description == "inherit")
    }
}
