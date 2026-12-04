import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Values

@Suite
struct `Length Viewport Tests` {
    @Test(arguments: [
        (W3C.CSS.Length.Unit.dvh, "100dvh"), (.dvw, "100dvw"), (.svh, "100svh"), (.svw, "100svw"), (.lvh, "100lvh"), (.lvw, "100lvw"),
    ])
    func `dynamic, small and large viewport units`(unit: W3C.CSS.Length.Unit, expected: String) {
        #expect(W3C.CSS.Length.length(100, unit).description == expected)
    }
}
