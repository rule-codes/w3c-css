import Testing
import W3C_CSS

@Suite struct `Serialization Tests` {
    @Test func `values are written with the separator between each two`() {
        var buffer: [Byte] = []
        W3C.CSS.Serialization.append([W3C.CSS.Global.inherit, .unset, .revertLayer], separator: ", ", into: &buffer)
        #expect(String(decoding: buffer, as: UTF8.self) == "inherit, unset, revert-layer")
    }
}
