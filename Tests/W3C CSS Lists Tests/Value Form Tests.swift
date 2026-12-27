import Testing
import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Lists
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `a list style writes the parts it has`() {
        #expect(W3C.CSS.ListStyle.combined(type: .disc, position: nil, image: .url("a.png")).description == "disc url(\"a.png\")")
        #expect(W3C.CSS.ListStyle.combined(type: nil, position: nil, image: nil).description == "initial")
        #expect(W3C.CSS.ListStyle.position(.inside).description == "inside")
    }

    @Test func `a counter without a value is its name`() {
        #expect(W3C.CSS.CounterReset.counter("a").description == "a")
    }
}
