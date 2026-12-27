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

    @Test(arguments: [
        ("\\41", "A"), ("\\41 b", "Ab"), ("\\41\r\nb", "Ab"), ("\\0000411", "A1"), ("\\10FFFF", "\u{10FFFF}"),
        ("\\FFFFFF", "\u{FFFD}"), ("\\0", "\u{FFFD}"), ("\\D800", "\u{FFFD}"), ("\\g", "g"), ("\\", "\u{FFFD}"), ("a\0", "a\u{FFFD}"),
    ])
    func `an escape stands for its scalar`(text: String, name: String) {
        #expect(Self.kinds(text) == [.ident(name)])
    }

    @Test func `positions count the bytes that were read, not the bytes they stand for`() {
        let tokens = W3C.CSS.Tokenizer.tokens(of: "\\1F600 é😀 'a\\\r\nb'\r\n#x")
        #expect(tokens.map(\.kind) == [.ident("😀é😀"), .whitespace, .string("ab"), .whitespace, .hash("x", .id)])
        #expect(tokens.map { $0.position.underlying.rawValue } == [0, 13, 14, 21, 23])
        #expect(tokens.map { $0.end.underlying.rawValue } == [13, 14, 21, 23, 25])
    }

    @Test func `text that ends early gives the tokens it has`() {
        #expect(Self.kinds("") == [])
        #expect(Self.kinds("/*") == [])
        #expect(Self.kinds("/") == [.delim("/")])
        #expect(Self.kinds("'a") == [.string("a")])
        #expect(Self.kinds("'a\\") == [.string("a")])
        #expect(Self.kinds("url(a") == [.url("a")])
        #expect(Self.kinds("url(a b") == [.badURL])
        #expect(Self.kinds("+") == [.delim("+")])
        #expect(Self.kinds("<!-") == [.delim("<"), .delim("!"), .delim("-")])
    }

    @Test func `the marks of a style sheet are told apart`() {
        #expect(
            Self.kinds(";:,[](){}") == [
                .semicolon, .colon, .comma, .leftBracket, .rightBracket, .leftParenthesis, .rightParenthesis, .leftBrace, .rightBrace,
            ]
        )
        #expect(Self.kinds("-->a") == [.commentCloser, .ident("a")])
        #expect(Self.kinds("-a --b -\\41 ") == [.ident("-a"), .whitespace, .ident("--b"), .whitespace, .ident("-A")])
        #expect(Self.kinds("->") == [.delim("-"), .delim(">")])
        #expect(
            Self.kinds("@1 #! \\\n") == [
                .delim("@"), .number(.init("1")), .whitespace, .delim("#"), .delim("!"), .whitespace, .delim("\\"), .whitespace,
            ]
        )
        #expect(Self.kinds("#\\41 ") == [.hash("A", .id)])
        #expect(Self.kinds("\\41 (") == [.function("A")])
    }

    @Test func `a comment ends at its own mark`() {
        #expect(Self.kinds("/*/a*/b") == [.ident("b")])
        #expect(Self.kinds("/***/b") == [.ident("b")])
        #expect(Self.kinds("/* a * / */b") == [.ident("b")])
    }

    @Test func `an exponent has a sign or none`() {
        #expect(
            Self.kinds("1e3 1e+3 1E-3") == [
                .number(.init("1e3")), .whitespace, .number(.init("1e+3")), .whitespace, .number(.init("1E-3")),
            ]
        )
        #expect(Self.kinds("1e+") == [.dimension(.init("1"), unit: "e"), .delim("+")])
    }

    @Test func `a url reads its escapes and refuses the rest`() {
        #expect(Self.kinds("url(a\\29 b)") == [.url("a)b")])
        #expect(Self.kinds("url(a\0)") == [.url("a\u{FFFD}")])
        #expect(Self.kinds("url( a )") == [.url("a")])
        #expect(Self.kinds("url(a") == [.url("a")])
        #expect(Self.kinds("url(a\\\n)b") == [.badURL, .ident("b")])
        #expect(Self.kinds("url(a\"b)c") == [.badURL, .ident("c")])
        #expect(Self.kinds("url(a b\\)c)d") == [.badURL, .ident("d")])
        #expect(Self.kinds("url(a\u{01})") == [.badURL])
    }

    @Test func `a string goes on after an escaped line end`() {
        #expect(Self.kinds("'a\\\r\nb\\\nc\\\rd'") == [.string("abcd")])
        #expect(Self.kinds("'\0'") == [.string("\u{FFFD}")])
        #expect(Self.kinds("'\\41\nb'") == [.string("Ab")])
        #expect(Self.kinds("'\\41\r\nb'") == [.string("Ab")])
    }

    @Test func `a url that ends early gives the token it has`() {
        #expect(Self.kinds("url(") == [.url("")])
        #expect(Self.kinds("url( ") == [.url("")])
        #expect(Self.kinds("\\\0") == [.ident("\u{FFFD}")])
    }
}
