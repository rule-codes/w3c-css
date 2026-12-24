import Testing
import W3C_CSS

@Suite struct `Tokenizer Tests` {
    static func kinds(_ text: String) -> [W3C.CSS.Token.Kind] {
        W3C.CSS.Tokenizer.tokens(of: text).map(\.kind)
    }

    @Test func `names, hashes and numbers are told apart`() {
        #expect(
            Self.kinds("a-b #c #1 @d e(") == [
                .ident("a-b"), .whitespace, .hash("c", .id), .whitespace, .hash("1", .unrestricted), .whitespace,
                .atKeyword("d"), .whitespace, .function("e"),
            ]
        )
        #expect(
            Self.kinds("+5 -.5e2% 2n-1") == [
                .number(.init("+5")), .whitespace, .percentage(.init("-.5e2")), .whitespace,
                .dimension(.init("2"), unit: "n-1"),
            ]
        )
    }

    @Test func `strings and urls`() {
        #expect(Self.kinds("\"a\\\"b\"") == [.string("a\"b")])
        #expect(Self.kinds("'a\nb") == [.badString, .whitespace, .ident("b")])
        #expect(
            Self.kinds("url( x.png ) url(\"y\") url(a b)") == [
                .url("x.png"), .whitespace, .function("url"), .string("y"), .rightParenthesis, .whitespace, .badURL,
            ]
        )
    }

    @Test func `comments give no token and positions count the text's bytes`() {
        let tokens = W3C.CSS.Tokenizer.tokens(of: "é/* x */<!--a-->")
        #expect(tokens.map(\.kind) == [.ident("é"), .commentOpener, .ident("a--"), .delim(">")])
        #expect(tokens.map { $0.position.underlying.rawValue } == [0, 9, 13, 16])
    }
}
