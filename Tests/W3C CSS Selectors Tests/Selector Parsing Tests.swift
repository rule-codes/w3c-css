import Cardinal
import Testing
import W3C_CSS
import W3C_CSS_Selectors

extension W3C.CSS.Selector {
    @Suite struct Parsing {}
}

extension W3C.CSS.Selector.Parsing {
    static let examples: [String] = [
        "h1", "h1, h2, h3", "*", "h1 em", "div * p", "div ol > li p", "math + p", "h1 ~ pre", "col.selected || td",
        "ns|h1", "*|h1", "|h1", "ns|*", "*|*", "|*", "[*|title]", "[|title]", "[ns|title=\"a\"]",
        "h1[title]", "span[class=\"example\"]", "span[hello=\"Cleveland\"][goodbye=\"Columbus\"]",
        "a[rel~=\"copyright\"]", "a[href=\"http://www.w3.org/\"]", "a[hreflang=fr]", "a[hreflang|=\"en\"]",
        "object[type^=\"image/\"]", "a[href$=\".html\"]", "p[title*=\"hello\"]", "[att=val i]", "[att=\"val\" s]",
        "#chapter1", "h1#chapter1", ".pastoral", "p.pastoral.marine", "&", "& > a", "a &:hover",
        "a:hover", "a:is(:hover, :focus)", ":where(.a, .b) p", "html:not(:lang(en))", "a:not(:disabled, .special)",
        "a:has(> img)", "dt:has(+ dt)", "section:not(:has(h1, h2, h3, h4, h5, h6))", "section:has(:not(h1, h2))",
        "p:lang(fr-be)", "p:lang(en, \"*-Latn\")", ":dir(ltr)", ":state(checked)",
        "tr:nth-child(2n+1)", "li:nth-child(-n+3 of li.important)", "tr:nth-last-child(even of .noti)",
        "img:nth-of-type(2n+1)", "img:nth-last-of-type(2)", ":nth-col(odd)", ":nth-last-col(n)",
        ":host", ":host(.a)", ":host-context(body.dark)", ":-x-unknown(a b, [c] {d} (e))",
        "p::first-line", "::before", "a::before:hover", "::slotted(span.a)", "::part(label active)",
        "::highlight(spelling)", "::cue(b)", "::view-transition-group(*)", "x-y::-webkit-scrollbar",
    ]

    @Test(arguments: examples)
    func `text to value to text to value`(_ text: String) throws {
        let value = try W3C.CSS.Selector.List(parsing: text)
        let again = try W3C.CSS.Selector.List(parsing: value.description)
        #expect(again == value)
        #expect(again.description == value.description)
    }

    @Test func `a complex selector holds its compounds and combinators`() throws {
        let value = try W3C.CSS.Selector(parsing: "ul.menu   >li#a+ b~c d||e")
        #expect(value.head.parts == [.type("ul"), .class("menu")])
        #expect(value.tail.map(\.combinator) == [.child, .next, .subsequent, .descendant, .column])
        #expect(value.description == "ul.menu > li#a + b ~ c d || e")
    }

    @Test func `white space around a combinator and a comment change nothing`() throws {
        let spaced = try W3C.CSS.Selector(parsing: " \n\ta  /* x */ >\r\n b ")
        #expect(spaced == (try W3C.CSS.Selector(parsing: "a>b")))
        #expect(try W3C.CSS.Selector(parsing: "a/**/.b").head.parts == [.type("a"), .class("b")])
    }

    @Test func `a relative selector keeps its combinator`() throws {
        #expect(try W3C.CSS.Selector.Relative(parsing: "> img").combinator == .child)
        #expect(try W3C.CSS.Selector.Relative(parsing: "img").combinator == nil)
        #expect(try W3C.CSS.Selector.Relative(parsing: "|| td").description == "|| td")
    }

    @Test func `a compound and a simple selector read alone`() throws {
        #expect(try W3C.CSS.Selector.Compound(parsing: "a.b#c").parts.count == 3)
        #expect(try W3C.CSS.Selector.Simple(parsing: "::after") == .pseudoElement(.init("after")))
        #expect(try W3C.CSS.Selector.Simple(parsing: " a ") == .type("a"))
        #expect(throws: W3C.CSS.Selector.Error.self) { try W3C.CSS.Selector.Simple(parsing: "a.b") }
        #expect(throws: W3C.CSS.Selector.Error.self) { try W3C.CSS.Selector.Simple(parsing: "") }
        #expect(throws: W3C.CSS.Selector.Error.self) { try W3C.CSS.Selector.Compound(parsing: "a b") }
    }

    @Test func `namespaces, operators and flags are read`() throws {
        #expect(try W3C.CSS.Selector.Simple(parsing: "svg|a") == .type(.init("a", namespace: .prefix("svg"))))
        #expect(try W3C.CSS.Selector.Simple(parsing: "*|*") == .namespacedUniversal(.any))
        #expect(
            try W3C.CSS.Selector.Simple(parsing: "[ xml|lang |= 'en' I ]")
                == .attribute(.init(attribute: "lang", value: "en", operator: .hyphenMatch, modifier: .insensitive, namespace: .prefix("xml")))
        )
        #expect(try W3C.CSS.Selector.Simple(parsing: "[a|=b]") == .attribute(.init(attribute: "a", value: "b", operator: .hyphenMatch)))
    }

    @Test func `pseudo names ignore ASCII case and the four old pseudo-elements take one colon`() throws {
        #expect(try W3C.CSS.Selector(parsing: "A:HOVER").description == "A:hover")
        #expect(try W3C.CSS.Selector(parsing: "p:Before").description == "p::before")
        #expect(try W3C.CSS.Selector.Simple(parsing: ":first-letter") == .pseudoElement(.init("first-letter")))
    }

    @Test func `escapes and quoted strings are read as CSS Syntax defines them`() throws {
        #expect(try W3C.CSS.Selector.Simple(parsing: #".\31 col"#) == .class("1col"))
        #expect(try W3C.CSS.Selector.Simple(parsing: #"#a\ b"#) == .id("a b"))
        #expect(try W3C.CSS.Selector.Simple(parsing: #".w-1\/2"#) == .class("w-1/2"))
        #expect(try W3C.CSS.Selector.Simple(parsing: #".\000041 b"#) == .class("Ab"))
        #expect(try W3C.CSS.Selector.Simple(parsing: #".\0 x"#) == .class("\u{FFFD}x"))
        let title = try W3C.CSS.Selector.Simple(parsing: "[title='say \"hi\" \\\n there']")
        #expect(title == .attribute(.init(attribute: "title", value: "say \"hi\"  there", operator: .equal)))
    }

    @Test func `the end of the text closes an attribute selector`() throws {
        #expect(try W3C.CSS.Selector(parsing: "[a=b").description == "[a=\"b\"]")
        #expect(try W3C.CSS.Selector(parsing: ":not(.a").description == ":not(.a)")
    }

    @Test func `is and where drop their invalid items`() throws {
        #expect(try W3C.CSS.Selector(parsing: ":is(a, ::before, 1, .b,)").description == ":is(a, .b)")
        #expect(try W3C.CSS.Selector(parsing: ":where()").description == ":where()")
        #expect(W3C.CSS.Selector.List(forgiving: "a, >, b").description == "a, b")
    }

    @Test(arguments: [
        ("", W3C.CSS.Selector.Error.Reason.expectedSelector, 0),
        ("a >", .expectedSelector, 3),
        ("a,, b", .expectedSelector, 2),
        ("a )", .unexpectedToken, 2),
        ("a.1", .unexpectedToken, 1),
        (". a", .expectedName, 1),
        ("#1", .expectedSelector, 0),
        ("é:not()", .expectedSelector, 7),
        ("[a=]", .invalidAttribute, 3),
        ("[a=b x]", .invalidAttribute, 5),
        (":nth-child(3 n)", .invalidNth, 13),
        (":is", .missingArgument, 1),
        (":has(:has(a))", .nestedHas, 5),
        (":not(::before)", .misplacedPseudoElement, 5),
        ("::before.a", .misplacedPseudoElement, 8),
        (":x()", .invalidArgument, 3),
        (":lang(en fr)", .invalidArgument, 9),
    ])
    func `a text that is no selector gives its reason and position`(_ text: String, _ reason: W3C.CSS.Selector.Error.Reason, _ position: Int) {
        let error = #expect(throws: W3C.CSS.Selector.Error.self) { try W3C.CSS.Selector.List(parsing: text) }
        #expect(error?.reason == reason)
        #expect(error.map { Int(bitPattern: $0.position) } == position)
    }

    @Test(
        arguments: [
            ("odd", 2, 1), ("even", 2, 0), ("ODD", 2, 1), ("5", 0, 5), ("+5", 0, 5), ("-5", 0, -5), ("2n+0", 2, 0),
            ("4n+1", 4, 1), ("4n+4", 4, 4), ("4n", 4, 0), ("10n-1", 10, -1), ("10n+9", 10, 9), ("10n+-1", 10, nil),
            ("0n+5", 0, 5), ("1n+0", 1, 0), ("n+0", 1, 0), ("n", 1, 0), ("+n", 1, 0), ("-n", -1, 0), ("-n+6", -1, 6),
            ("-4n+10", -4, 10), ("0n+0", 0, 0), ("3n + 1", 3, 1), ("+3n - 2", 3, -2), ("-n+ 6", -1, 6), ("+6", 0, 6),
            ("n- 1", 1, -1), ("-n- 1", -1, -1), ("2n- 1", 2, -1), ("n-3", 1, -3), ("-n-3", -1, -3), ("2N+1", 2, 1),
            ("3 n", 0, nil), ("+ 2n", 0, nil), ("+ 2", 0, nil), ("3n + -6", 3, nil), ("2.5n", 0, nil), ("n+1.5", 0, nil),
            ("x", 0, nil), ("+x", 0, nil), ("2x", 0, nil),
        ] as [(String, Int, Int?)]
    )
    func `An+B is read`(_ text: String, _ step: Int, _ offset: Int?) throws {
        if let offset {
            let value = try W3C.CSS.Selector.Nth(parsing: text)
            #expect(value == W3C.CSS.Selector.Nth(step: step, offset: offset))
        } else {
            #expect(throws: W3C.CSS.Selector.Error.self) { try W3C.CSS.Selector.Nth(parsing: text) }
        }
    }

    @Test(arguments: [
        ("*", 0, 0, 0), ("li", 0, 0, 1), ("ul li", 0, 0, 2), ("ul ol+li", 0, 0, 3), ("h1 + *[rel=up]", 0, 1, 1),
        ("ul ol li.red", 0, 1, 3), ("li.red.level", 0, 2, 1), ("#x34y", 1, 0, 0), ("#s12:not(FOO)", 1, 0, 1),
        (".foo :is(.bar, #baz)", 1, 1, 0), (":is(em, #foo)", 1, 0, 0), (".qux:where(em, #foo#bar#baz)", 0, 1, 0),
        (":nth-child(even of li, .item)", 0, 2, 0), (":not(em, strong#foo)", 1, 0, 1), ("a:has(> img.x)", 0, 1, 2),
        ("p::first-line", 0, 0, 2), ("::slotted(.a)", 0, 1, 1), (":host(#a)", 1, 1, 0),
    ])
    func `specificity counts as Selectors Level 4 does`(_ text: String, _ ids: Cardinal, _ classes: Cardinal, _ types: Cardinal) throws {
        let value = try W3C.CSS.Selector(parsing: text)
        #expect(value.specificity() == .init(ids: ids, classes: classes, types: types))
    }

    @Test func `a nesting selector counts its parent`() throws {
        let value = try W3C.CSS.Selector(parsing: "& a")
        #expect(value.specificity(parent: .init(ids: 1)) == .init(ids: 1, types: 1))
    }
}
