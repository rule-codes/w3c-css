import Testing
import W3C_CSS_Containment
import W3C_CSS_Shared

@Suite struct `Content Tests` {
    @Test func `strings are escaped and the alternative text is quoted once`() {
        #expect(W3C.CSS.Content.imageWithAlt(image: "a.png", alt: "A \"b\"").description == #"url("a.png") / "A \"b\"""#)
        #expect(W3C.CSS.Content.counters(name: "item", separator: "\"").description == #"counters(item, "\"")"#)
        #expect(W3C.CSS.Content.text("x\ny").description == #""x\a y""#)
    }
}
