import Testing
import W3C_CSS_Containment
import W3C_CSS_Shared

@Suite struct `Content Tests` {
    @Test func `strings are escaped and the alternative text is quoted once`() {
        #expect(Content.imageWithAlt(image: "a.png", alt: "A \"b\"").description == #"url("a.png") / "A \"b\"""#)
        #expect(Content.counters(name: "item", separator: "\"").description == #"counters(item, "\"")"#)
        #expect(Content.text("x\ny").description == #""x\a y""#)
    }
}
