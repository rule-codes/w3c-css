import Byte
import Testing
import W3C_CSS

@Suite struct `W3C.CSS.Substitution Tests` {
    @Test(arguments: [
        (W3C.CSS.Substitution("--a"), "var(--a)"),
        (W3C.CSS.Substitution("--a", fallback: "1px"), "var(--a, 1px)"),
    ])
    func `the bytes and the description are the same text`(_ substitution: W3C.CSS.Substitution, _ text: String) {
        var buffer: [Byte] = []
        W3C.CSS.Substitution.serialize(substitution, into: &buffer)
        #expect(buffer == text.utf8.map(Byte.init(bitPattern:)))
        #expect(substitution.description == text)
    }

    @Test func `a global value may be a substitution`() {
        #expect(String(W3C.CSS.Global.substitution(.init("x"))) == "var(--x)")
    }
}
