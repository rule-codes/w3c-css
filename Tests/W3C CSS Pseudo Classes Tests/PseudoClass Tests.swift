import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Pseudo_Classes

enum `PseudoClass Tests` {}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Basic Initialization` {
        @Test func `hover pseudo class`() {
            let hover = W3C.CSS.Hover()
            #expect(hover.description == ":hover")
        }

        @Test func `active pseudo class`() {
            let active = W3C.CSS.Active()
            #expect(active.description == ":active")
        }

        @Test func `focus pseudo class`() {
            let focus = W3C.CSS.Focus()
            #expect(focus.description == ":focus")
        }

        @Test func `visited pseudo class`() {
            let visited = W3C.CSS.Visited()
            #expect(visited.description == ":visited")
        }

        @Test func `link pseudo class`() {
            let link = W3C.CSS.Link()
            #expect(link.description == ":link")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Structural` {
        @Test func `first child pseudo class`() {
            let firstChild = W3C.CSS.FirstChild()
            #expect(firstChild.description == ":first-child")
        }

        @Test func `last child pseudo class`() {
            let lastChild = W3C.CSS.LastChild()
            #expect(lastChild.description == ":last-child")
        }

        @Test func `only child pseudo class`() {
            let onlyChild = W3C.CSS.OnlyChild()
            #expect(onlyChild.description == ":only-child")
        }

        @Test func `first of type pseudo class`() {
            let firstOfType = W3C.CSS.FirstOfType()
            #expect(firstOfType.description == ":first-of-type")
        }

        @Test func `last of type pseudo class`() {
            let lastOfType = W3C.CSS.LastOfType()
            #expect(lastOfType.description == ":last-of-type")
        }

        @Test func `only of type pseudo class`() {
            let onlyOfType = W3C.CSS.OnlyOfType()
            #expect(onlyOfType.description == ":only-of-type")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Nth Child` {
        @Test(arguments: [
            (1, ":nth-child(1)"),
            (2, ":nth-child(2)"),
            (5, ":nth-child(5)"),
            (10, ":nth-child(10)"),
        ])
        func `nth child with numeric value`(
            n: Int,
            expected: String
        ) {
            let nthChild = W3C.CSS.NthChild(n)
            #expect(nthChild.description == expected)
        }

        @Test func `nth child with odd keyword`() {
            let nthChild = W3C.CSS.NthChild.odd
            #expect(nthChild.description == ":nth-child(odd)")
        }

        @Test func `nth child with even keyword`() {
            let nthChild = W3C.CSS.NthChild.even
            #expect(nthChild.description == ":nth-child(even)")
        }

        @Test(arguments: [
            ("2n", ":nth-child(2n)"),
            ("2n+1", ":nth-child(2n+1)"),
            ("3n", ":nth-child(3n)"),
            ("-n+3", ":nth-child(-n+3)"),
        ])
        func `nth child with formula`(
            formula: String,
            expected: String
        ) {
            let nthChild = W3C.CSS.NthChild(formula: formula)
            #expect(nthChild.description == expected)
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Nth Last Child` {
        @Test(arguments: [
            (1, ":nth-last-child(1)"),
            (2, ":nth-last-child(2)"),
            (3, ":nth-last-child(3)"),
        ])
        func `nth last child with numeric value`(
            n: Int,
            expected: String
        ) {
            let nthLastChild = W3C.CSS.NthLastChild(n)
            #expect(nthLastChild.description == expected)
        }

        @Test func `nth last child with odd keyword`() {
            let nthLastChild = W3C.CSS.NthLastChild.odd
            #expect(nthLastChild.description == ":nth-last-child(odd)")
        }

        @Test func `nth last child with even keyword`() {
            let nthLastChild = W3C.CSS.NthLastChild.even
            #expect(nthLastChild.description == ":nth-last-child(even)")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Nth Of Type` {
        @Test(arguments: [
            (1, ":nth-of-type(1)"),
            (2, ":nth-of-type(2)"),
            (5, ":nth-of-type(5)"),
        ])
        func `nth of type with numeric value`(
            n: Int,
            expected: String
        ) {
            let nthOfType = W3C.CSS.NthOfType(n)
            #expect(nthOfType.description == expected)
        }

        @Test func `nth of type with odd keyword`() {
            let nthOfType = W3C.CSS.NthOfType.odd
            #expect(nthOfType.description == ":nth-of-type(odd)")
        }

        @Test func `nth of type with even keyword`() {
            let nthOfType = W3C.CSS.NthOfType.even
            #expect(nthOfType.description == ":nth-of-type(even)")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Nth Last Of Type` {
        @Test(arguments: [
            (1, ":nth-last-of-type(1)"),
            (2, ":nth-last-of-type(2)"),
            (3, ":nth-last-of-type(3)"),
        ])
        func `nth last of type with numeric value`(
            n: Int,
            expected: String
        ) {
            let nthLastOfType = W3C.CSS.NthLastOfType(n)
            #expect(nthLastOfType.description == expected)
        }

        @Test func `nth last of type with odd keyword`() {
            let nthLastOfType = W3C.CSS.NthLastOfType.odd
            #expect(nthLastOfType.description == ":nth-last-of-type(odd)")
        }

        @Test func `nth last of type with even keyword`() {
            let nthLastOfType = W3C.CSS.NthLastOfType.even
            #expect(nthLastOfType.description == ":nth-last-of-type(even)")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Form States` {
        @Test func `checked pseudo class`() {
            let checked = W3C.CSS.Checked()
            #expect(checked.description == ":checked")
        }

        @Test func `disabled pseudo class`() {
            let disabled = W3C.CSS.Disabled()
            #expect(disabled.description == ":disabled")
        }

        @Test func `enabled pseudo class`() {
            let enabled = W3C.CSS.Enabled()
            #expect(enabled.description == ":enabled")
        }

        @Test func `required pseudo class`() {
            let required = W3C.CSS.Required()
            #expect(required.description == ":required")
        }

        @Test func `optional pseudo class`() {
            let optional = W3C.CSS.Optional()
            #expect(optional.description == ":optional")
        }

        @Test func `read only pseudo class`() {
            let readOnly = W3C.CSS.ReadOnly()
            #expect(readOnly.description == ":read-only")
        }

        @Test func `read write pseudo class`() {
            let readWrite = W3C.CSS.ReadWrite()
            #expect(readWrite.description == ":read-write")
        }

        @Test func `placeholder shown pseudo class`() {
            let placeholderShown = W3C.CSS.PlaceholderShown()
            #expect(placeholderShown.description == ":placeholder-shown")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Validation States` {
        @Test func `valid pseudo class`() {
            let valid = W3C.CSS.Valid()
            #expect(valid.description == ":valid")
        }

        @Test func `invalid pseudo class`() {
            let invalid = W3C.CSS.Invalid()
            #expect(invalid.description == ":invalid")
        }

        @Test func `in range pseudo class`() {
            let inRange = W3C.CSS.InRange()
            #expect(inRange.description == ":in-range")
        }

        @Test func `out of range pseudo class`() {
            let outOfRange = W3C.CSS.OutOfRange()
            #expect(outOfRange.description == ":out-of-range")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - UI States` {
        @Test func `default pseudo class`() {
            let defaultState = W3C.CSS.Default()
            #expect(defaultState.description == ":default")
        }

        @Test func `indeterminate pseudo class`() {
            let indeterminate = W3C.CSS.Indeterminate()
            #expect(indeterminate.description == ":indeterminate")
        }

        @Test func `blank pseudo class`() {
            let blank = W3C.CSS.Blank()
            #expect(blank.description == ":blank")
        }

        @Test func `empty pseudo class`() {
            let empty = W3C.CSS.Empty()
            #expect(empty.description == ":empty")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Not` {
        @Test func `not pseudo class with class selector`() {
            let not = W3C.CSS.Not(".disabled")
            #expect(not.description == ":not(.disabled)")
        }

        @Test func `not pseudo class with id selector`() {
            let not = W3C.CSS.Not("#header")
            #expect(not.description == ":not(#header)")
        }

        @Test func `not pseudo class with element selector`() {
            let not = W3C.CSS.Not("div")
            #expect(not.description == ":not(div)")
        }

        @Test func `not pseudo class with attribute selector`() {
            let not = W3C.CSS.Not("[disabled]")
            #expect(not.description == ":not([disabled])")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Is` {
        @Test func `is pseudo class with single selector`() {
            let `is` = W3C.CSS.Is("div")
            #expect(`is`.description == ":is(div)")
        }

        @Test func `is pseudo class with multiple selectors`() {
            let `is` = W3C.CSS.Is("div, p, span")
            #expect(`is`.description == ":is(div, p, span)")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Where` {
        @Test func `where pseudo class with single selector`() {
            let whereClause = W3C.CSS.Where("div")
            #expect(whereClause.description == ":where(div)")
        }

        @Test func `where pseudo class with multiple selectors`() {
            let whereClause = W3C.CSS.Where("div, p, span")
            #expect(whereClause.description == ":where(div, p, span)")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Has` {
        @Test func `has pseudo class with child selector`() {
            let has = W3C.CSS.Has("img")
            #expect(has.description == ":has(img)")
        }

        @Test func `has pseudo class with descendant selector`() {
            let has = W3C.CSS.Has(".active")
            #expect(has.description == ":has(.active)")
        }

        @Test func `has pseudo class with complex selector`() {
            let has = W3C.CSS.Has("> .child")
            #expect(has.description == ":has(> .child)")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Location` {
        @Test func `target pseudo class`() {
            let target = W3C.CSS.Target()
            #expect(target.description == ":target")
        }

        @Test func `any link pseudo class`() {
            let anyLink = W3C.CSS.AnyLink()
            #expect(anyLink.description == ":any-link")
        }

        @Test func `local link pseudo class`() {
            let localLink = W3C.CSS.LocalLink()
            #expect(localLink.description == ":local-link")
        }

        @Test func `target within pseudo class`() {
            let targetWithin = W3C.CSS.TargetWithin()
            #expect(targetWithin.description == ":target-within")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - User Actions` {
        @Test func `focus visible pseudo class`() {
            let focusVisible = W3C.CSS.FocusVisible()
            #expect(focusVisible.description == ":focus-visible")
        }

        @Test func `focus within pseudo class`() {
            let focusWithin = W3C.CSS.FocusWithin()
            #expect(focusWithin.description == ":focus-within")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Document Structure` {
        @Test func `root pseudo class`() {
            let root = W3C.CSS.Root()
            #expect(root.description == ":root")
        }

        @Test func `scope pseudo class`() {
            let scope = W3C.CSS.Scope()
            #expect(scope.description == ":scope")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Language` {
        @Test(arguments: [
            ("en", ":lang(en)"),
            ("fr", ":lang(fr)"),
            ("de", ":lang(de)"),
            ("ja", ":lang(ja)"),
        ])
        func `lang pseudo class with language code`(
            lang: String,
            expected: String
        ) {
            let language = W3C.CSS.Lang(lang)
            #expect(language.description == expected)
        }

        @Test func `lang pseudo class with region code`() {
            let language = W3C.CSS.Lang("en-US")
            #expect(language.description == ":lang(en-US)")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Directionality` {
        @Test func `dir ltr pseudo class`() {
            let dir = W3C.CSS.Dir(.ltr)
            #expect(dir.description == ":dir(ltr)")
        }

        @Test func `dir rtl pseudo class`() {
            let dir = W3C.CSS.Dir(.rtl)
            #expect(dir.description == ":dir(rtl)")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Edge Cases` {
        @Test func `nth child with zero`() {
            let nthChild = W3C.CSS.NthChild(0)
            #expect(nthChild.description == ":nth-child(0)")
        }

        @Test func `nth child with negative`() {
            let nthChild = W3C.CSS.NthChild(-1)
            #expect(nthChild.description == ":nth-child(-1)")
        }

        @Test func `empty lang code`() {
            let language = W3C.CSS.Lang("")
            #expect(language.description == ":lang()")
        }

        @Test func `not with empty selector`() {
            let not = W3C.CSS.Not("")
            #expect(not.description == ":not()")
        }

        @Test func `complex formula in nth child`() {
            let nthChild = W3C.CSS.NthChild(formula: "3n+2")
            #expect(nthChild.description == ":nth-child(3n+2)")
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Hashable Conformance` {
        @Test func `equal pseudo classes are equal`() {
            let hover1 = W3C.CSS.Hover()
            let hover2 = W3C.CSS.Hover()
            #expect(hover1 == hover2)
        }

        @Test func `pseudo classes can be used in set`() {
            let set: Set<W3C.CSS.Hover> = [W3C.CSS.Hover(), W3C.CSS.Hover()]
            #expect(set.count == 1)
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - Sendable Conformance` {
        @Test func `pseudo classes are sendable`() async {
            let hover = W3C.CSS.Hover()

            await Task {
                #expect(hover.description == ":hover")
            }.value
        }
    }
}

extension `PseudoClass Tests` {
    @Suite
    struct `PseudoClass - CSS Rule Usage` {
        @Test func `hover in css rule`() {
            let rule = "a\(W3C.CSS.Hover()) { color: blue; }"
            #expect(rule == "a:hover { color: blue; }")
        }

        @Test func `first child in css rule`() {
            let rule = "li\(W3C.CSS.FirstChild()) { margin-top: 0; }"
            #expect(rule == "li:first-child { margin-top: 0; }")
        }

        @Test func `nth child in css rule`() {
            let rule = "tr\(W3C.CSS.NthChild(2)) { background: gray; }"
            #expect(rule == "tr:nth-child(2) { background: gray; }")
        }

        @Test func `not in css rule`() {
            let rule = "input\(W3C.CSS.Not("[type='submit']")) { border: 1px solid; }"
            #expect(rule == "input:not([type='submit']) { border: 1px solid; }")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `PseudoClass - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `simple pseudo class creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.Hover()
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `nth child creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.NthChild(i)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `not pseudo class creation 50K times`() {
            (0..<50_000).forEach { i in
                _ = W3C.CSS.Not(".class-\(i)")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `lang pseudo class creation 50K times`() {
            for _ in 0..<50_000 {
                _ = W3C.CSS.Lang("en")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `pseudo class comparison 100K times`() {
            let hover1 = W3C.CSS.Hover()
            let hover2 = W3C.CSS.Hover()

            for _ in 0..<100_000 {
                _ = hover1 == hover2
            }
        }
    }
}
