import Testing
import W3C
import W3C_CSS
import W3C_CSS_Selectors

@Suite struct `Value Form Tests` {
    @Test func `text that is no selector is refused`() throws {
        let texts = [
            ":1", ":not(::before)", ":not(::slotted(a))", ":lang(1)", ":dir(1)", ":foo(a", ":foo(\"a\n)", ":foo(])", ":foo()", ":foo( )", "|.a",
            "[1]", "[a!b]", "[a=b x]", "[a=b 1]", "[a=1]", ":is", ":has(:has(a))", ":nth-child(1.5)", ":nth-child(\"a\")", ":nth-child(nx)",
            ":nth-child(2n of)", ":nth-child(2n x)", "::before.a", "", "a,", "a b)",
        ]
        for text in texts {
            #expect(throws: W3C.CSS.Selector.Error.self, "\(text)") { try W3C.CSS.Selector.List(parsing: text) }
        }
    }

    @Test func `white space around arguments changes nothing`() throws {
        let pairs = [
            (":nth-child( 2n+1 )", ":nth-child(2n+1)"), (":has( > a ,  > b )", ":has(> a, > b)"), ("::part( label  active )", "::part(label active)"),
            ("a , b", "a, b"), (":foo( a b )", ":foo(a b)"), ("a |b", "a |b"), (":nth-child(2n-1)", ":nth-child(2n-1)"),
        ]
        for (text, expected) in pairs {
            #expect(try W3C.CSS.Selector.List(parsing: text).description == expected)
        }
    }

    @Test func `an argument keeps its brackets`() throws {
        let texts = [":foo([a])", ":foo({a})", "::highlight(a)", "::cue(b, i)", "::foo(a b)", ":--Foo"]
        for text in texts {
            #expect(try W3C.CSS.Selector.List(parsing: text).description == text)
        }
    }

    @Test func `a forgiving list drops only the items it cannot read`() {
        #expect(W3C.CSS.Selector.List(forgiving: "a, 1, b").description == "a, b")
        #expect(W3C.CSS.Selector.List(forgiving: "a:is(b, c), :foo([,]), :foo({,})").selectors.count == 3)
        #expect(W3C.CSS.Selector.List(forgiving: "::slotted(a)(,), b").description == "b")
        #expect(W3C.CSS.Selector.List(forgiving: "").selectors.isEmpty)
        #expect(W3C.CSS.Selector.List(forgiving: ":is([)], a)").description == ":is(a)")
        #expect(W3C.CSS.Selector.List(forgiving: ":is({)}, a)").description == ":is(a)")
    }

    @Test func `a type without a namespace differs from a type that names none`() throws {
        #expect(try W3C.CSS.Selector(parsing: "|h1") != W3C.CSS.Selector(parsing: "h1"))
        #expect(try W3C.CSS.Selector(parsing: "|h1").description == "|h1")
    }

    @Test func `a joined selector keeps the whole of the other`() {
        let inner = W3C.CSS.Selector.type("b").child(.type("c"))
        #expect(W3C.CSS.Selector.type("a").descendant(inner).description == "a b > c")
    }

    @Test func `specificity counts ids before classes before types`() throws {
        typealias Specificity = W3C.CSS.Selector.Specificity
        #expect(Specificity(types: 9) < Specificity(classes: 1))
        #expect(Specificity(classes: 9) < Specificity(ids: 1))
        #expect(!(Specificity(ids: 1) < Specificity(ids: 1)))
        #expect(try W3C.CSS.Selector(parsing: "::view-transition-group(*)").specificity() == .zero)
        #expect(try W3C.CSS.Selector(parsing: "::view-transition-group(a)").specificity() == .init(types: 1))
        #expect(try W3C.CSS.Selector(parsing: "::highlight(a)").specificity() == .init(types: 1))
        #expect(try W3C.CSS.Selector(parsing: ":foo(a)").specificity() == .init(classes: 1))
        #expect(W3C.CSS.Selector.Pseudo.Element("slotted", "1").specificity() == .init(types: 1))
    }
}
