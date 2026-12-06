import Testing
import W3C_CSS

@Suite struct `Serialization Tests` {
    static func written(_ value: Double) -> String {
        var buffer: [Byte] = []
        W3C.CSS.Serialization.append(value, into: &buffer)
        return String(decoding: buffer, as: UTF8.self)
    }

    static let numbers: [Double] = [
        0, -0.0, 1, -1, 0.5, 0.3, 0.1 + 0.2, 150, 1_000, 12.25, -0.75, 1e-7, 2.5e-5, 1e16, 1.5e20, 123_456_789.125,
        .pi, .leastNonzeroMagnitude, .greatestFiniteMagnitude, .infinity, -.infinity, .nan,
    ]

    @Test(arguments: Self.numbers)
    func `a number is written as Formatter.Number writes it`(value: Double) {
        #expect(Self.written(value) == value.formatted(Formatter.Number()))
    }

    @Test func `values are written with the separator between each two`() {
        var buffer: [Byte] = []
        W3C.CSS.Serialization.append([W3C.CSS.Global.inherit, .unset, .revertLayer], separator: ", ", into: &buffer)
        #expect(String(decoding: buffer, as: UTF8.self) == "inherit, unset, revert-layer")
    }
}
