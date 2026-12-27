import Testing
import W3C_CSS
import W3C_CSS_Values

@Suite struct `Ratio Range Tests` {
    @Test func `a ratio of very large sides is simplified`() throws {
        #expect(try W3C.CSS.Ratio(1e300, 1e300).simplified() == .square)
        #expect(try W3C.CSS.Ratio(3e19, 2e19).simplified() == W3C.CSS.Ratio(3, 2))
        #expect(try W3C.CSS.Ratio(.infinity, 2).simplified() == W3C.CSS.Ratio(.infinity, 2))
    }

    @Test(arguments: [(1920.0, 1080.0, 16.0, 9.0), (7, 7, 1, 1), (17, 5, 17, 5), (0, 5, 0, 1), (5, 0, 1, 0), (0, 0, 0, 0), (1.5, 3, 1.5, 3)])
    func `a ratio is divided by the greatest whole divisor of its sides`(width: Double, height: Double, across: Double, down: Double) throws {
        #expect(try W3C.CSS.Ratio(width, height).simplified() == W3C.CSS.Ratio(across, down))
    }

    @Test func `the sides of a ratio may be zero`() {
        #expect(W3C.CSS.Ratio(width: 0, height: 9).description == "0 / 9")
        #expect(W3C.CSS.Ratio(width: 16, height: 0).description == "16 / 0")
    }

    @Test func `a literal ratio starts at zero`() async {
        #expect(W3C.CSS.Ratio(integerLiteral: 0).width == 0)
        #expect(W3C.CSS.Ratio(floatLiteral: 0).width == 0)
        await #expect(processExitsWith: .failure) { _ = W3C.CSS.Ratio(integerLiteral: -1) }
        await #expect(processExitsWith: .failure) { _ = W3C.CSS.Ratio(floatLiteral: -.leastNonzeroMagnitude) }
    }

    @Test func `a side that is no whole number is left as it is`() throws {
        #expect(try W3C.CSS.Ratio(1e-10, 4).simplified() == W3C.CSS.Ratio(1e-10, 4))
    }
}
