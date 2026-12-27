import Testing
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Values

@Suite struct `BorderRadius Tests` {
    @Test(arguments: [(0, "0px"), (1, "1px"), (2, "1px 2px"), (3, "1px 2px 3px"), (4, "1px 2px 3px 4px"), (6, "1px 2px 3px 4px")])
    func `a list of radii gives its first four`(count: Int, expected: String) {
        let radii = [1.0, 2, 3, 4, 5, 6].prefix(count).map { W3C.CSS.LengthPercentage.px($0) }
        #expect(W3C.CSS.BorderRadius(radii).description == expected)
        #expect(W3C.CSS.BorderRadius(radii, []).description == expected)
    }
}
