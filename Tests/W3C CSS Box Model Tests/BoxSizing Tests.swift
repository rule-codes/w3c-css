import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Box_Model

enum `BoxSizing Tests` {}

extension `BoxSizing Tests` {
    @Suite
    struct `BoxSizing - Enum Cases and Description` {
        @Test(arguments: [
            (W3C.CSS.BoxSizing.contentBox, "content-box"),
            (.borderBox, "border-box"),
        ])
        func `box-sizing description returns CSS keyword`(sizing: W3C.CSS.BoxSizing, expected: String) {
            #expect(sizing.description == expected)
        }

        @Test func `property name is box-sizing`() {
            #expect(W3C.CSS.BoxSizing.property == "box-sizing")
        }

        @Test func `equal box-sizing values are equal`() {
            #expect(W3C.CSS.BoxSizing.borderBox == W3C.CSS.BoxSizing.borderBox)
            #expect(W3C.CSS.BoxSizing.contentBox != W3C.CSS.BoxSizing.borderBox)
        }
    }
}
