import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Flexbox

@Suite
struct `BoxOrient Tests` {
    @Test(arguments: [(W3C.CSS.BoxOrient.horizontal, "horizontal"), (.vertical, "vertical"), (.inlineAxis, "inline-axis"), (.blockAxis, "block-axis")])
    func `keywords`(value: W3C.CSS.BoxOrient, expected: String) {
        #expect(value.description == expected)
        #expect(W3C.CSS.BoxOrient.property == "box-orient")
    }
}
