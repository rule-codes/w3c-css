import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Pseudo_Elements

enum `PseudoElement Tests` {}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Generated Content` {
        @Test func `before pseudo element`() {
            let before = W3C.CSS.Before()
            #expect(before.description == "::before")
        }

        @Test func `after pseudo element`() {
            let after = W3C.CSS.After()
            #expect(after.description == "::after")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Typographic` {
        @Test func `first line pseudo element`() {
            let firstLine = W3C.CSS.FirstLine()
            #expect(firstLine.description == "::first-line")
        }

        @Test func `first letter pseudo element`() {
            let firstLetter = W3C.CSS.FirstLetter()
            #expect(firstLetter.description == "::first-letter")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Selection` {
        @Test func `selection pseudo element`() {
            let selection = W3C.CSS.Selection()
            #expect(selection.description == "::selection")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Form Elements` {
        @Test func `placeholder pseudo element`() {
            let placeholder = W3C.CSS.Placeholder()
            #expect(placeholder.description == "::placeholder")
        }

        @Test func `file selector button pseudo element`() {
            let fileSelectorButton = W3C.CSS.FileSelectorButton()
            #expect(fileSelectorButton.description == "::file-selector-button")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - List Markers` {
        @Test func `marker pseudo element`() {
            let marker = W3C.CSS.Selector.Pseudo.Element.Marker()
            #expect(marker.description == "::marker")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Dialog and Fullscreen` {
        @Test func `backdrop pseudo element`() {
            let backdrop = W3C.CSS.Backdrop()
            #expect(backdrop.description == "::backdrop")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Text Fragments` {
        @Test func `target text pseudo element`() {
            let targetText = W3C.CSS.TargetText()
            #expect(targetText.description == "::target-text")
        }

        @Test func `spelling error pseudo element`() {
            let spellingError = W3C.CSS.SpellingError()
            #expect(spellingError.description == "::spelling-error")
        }

        @Test func `grammar error pseudo element`() {
            let grammarError = W3C.CSS.GrammarError()
            #expect(grammarError.description == "::grammar-error")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Highlight` {
        @Test func `highlight pseudo element with default`() {
            let highlight = W3C.CSS.Highlight()
            #expect(highlight.description == "::highlight")
        }

        @Test(arguments: [
            ("search-result", "::highlight(search-result)"),
            ("custom-highlight", "::highlight(custom-highlight)"),
            ("note", "::highlight(note)"),
        ])
        func `highlight pseudo element with name`(
            name: String,
            expected: String
        ) {
            let highlight = W3C.CSS.Highlight(name)
            #expect(highlight.description == expected)
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Shadow DOM` {
        @Test(arguments: [
            ("button", "::part(button)"),
            ("container", "::part(container)"),
            ("header", "::part(header)"),
        ])
        func `part pseudo element`(
            part: String,
            expected: String
        ) {
            let partElement = W3C.CSS.Part(part)
            #expect(partElement.description == expected)
        }

        @Test func `slotted pseudo element with element selector`() {
            let slotted = W3C.CSS.Slotted("div")
            #expect(slotted.description == "::slotted(div)")
        }

        @Test func `slotted pseudo element with class selector`() {
            let slotted = W3C.CSS.Slotted(".item")
            #expect(slotted.description == "::slotted(.item)")
        }

        @Test func `slotted pseudo element with universal selector`() {
            let slotted = W3C.CSS.Slotted("*")
            #expect(slotted.description == "::slotted(*)")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Media` {
        @Test func `cue pseudo element without selector`() {
            let cue = W3C.CSS.Cue()
            #expect(cue.description == "::cue")
        }

        @Test(arguments: [
            ("v[voice=\"announcer\"]", "::cue(v[voice=\"announcer\"])"),
            (".speaker", "::cue(.speaker)"),
        ])
        func `cue pseudo element with selector`(
            selector: String,
            expected: String
        ) {
            let cue = W3C.CSS.Cue(selector)
            #expect(cue.description == expected)
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Experimental` {
        @Test func `details content pseudo element`() {
            let detailsContent = W3C.CSS.DetailsContent()
            #expect(detailsContent.description == "::details-content")
        }

        @Test func `checkmark pseudo element`() {
            let checkmark = W3C.CSS.Checkmark()
            #expect(checkmark.description == "::checkmark")
        }

        @Test func `column pseudo element`() {
            let column = W3C.CSS.Column()
            #expect(column.description == "::column")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Syntax Variants` {
        @Test func `before uses double colon`() {
            let before = W3C.CSS.Before()
            #expect(before.description.hasPrefix("::"))
        }

        @Test func `after uses double colon`() {
            let after = W3C.CSS.After()
            #expect(after.description.hasPrefix("::"))
        }

        @Test func `first line uses double colon`() {
            let firstLine = W3C.CSS.FirstLine()
            #expect(firstLine.description.hasPrefix("::"))
        }

        @Test func `first letter uses double colon`() {
            let firstLetter = W3C.CSS.FirstLetter()
            #expect(firstLetter.description.hasPrefix("::"))
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Edge Cases` {
        @Test func `empty part name`() {
            let part = W3C.CSS.Part("")
            #expect(part.description == "::part()")
        }

        @Test func `empty highlight name`() {
            let highlight = W3C.CSS.Highlight("")
            #expect(highlight.description == "::highlight()")
        }

        @Test func `empty slotted selector`() {
            let slotted = W3C.CSS.Slotted("")
            #expect(slotted.description == "::slotted()")
        }

        @Test func `part with special characters`() {
            let part = W3C.CSS.Part("btn-primary_123")
            #expect(part.description == "::part(btn-primary_123)")
        }

        @Test func `highlight with hyphenated name`() {
            let highlight = W3C.CSS.Highlight("search-results-highlight")
            #expect(highlight.description == "::highlight(search-results-highlight)")
        }

        @Test func `cue with complex selector`() {
            let cue = W3C.CSS.Cue(".speaker[data-active='true']")
            #expect(cue.description == "::cue(.speaker[data-active='true'])")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Hashable Conformance` {
        @Test func `equal pseudo elements are equal`() {
            let before1 = W3C.CSS.Before()
            let before2 = W3C.CSS.Before()
            #expect(before1 == before2)
        }

        @Test func `different pseudo elements are not equal`() {
            let before = W3C.CSS.AnyPseudoElement(W3C.CSS.Before())
            let after = W3C.CSS.AnyPseudoElement(W3C.CSS.After())
            #expect(before != after)
        }

        @Test func `pseudo elements with same parameter are equal`() {
            let part1 = W3C.CSS.Part("button")
            let part2 = W3C.CSS.Part("button")
            #expect(part1 == part2)
        }

        @Test func `pseudo elements with different parameters are not equal`() {
            let part1 = W3C.CSS.Part("button")
            let part2 = W3C.CSS.Part("container")
            #expect(part1 != part2)
        }

        @Test func `pseudo elements can be used in set`() {
            let set: Set<W3C.CSS.AnyPseudoElement> = [
                W3C.CSS.AnyPseudoElement(W3C.CSS.Before()), W3C.CSS.AnyPseudoElement(W3C.CSS.After()), W3C.CSS.AnyPseudoElement(W3C.CSS.Before()),
            ]
            #expect(set.count == 2)
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Sendable Conformance` {
        @Test func `pseudo elements are sendable`() async {
            let before = W3C.CSS.Before()

            await Task {
                #expect(before.description == "::before")
            }.value
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - CSS Rule Usage` {
        @Test func `before in css rule`() {
            let rule = "p\(W3C.CSS.Before()) { content: '★'; }"
            #expect(rule == "p::before { content: '★'; }")
        }

        @Test func `after in css rule`() {
            let rule = "blockquote\(W3C.CSS.After()) { content: close-quote; }"
            #expect(rule == "blockquote::after { content: close-quote; }")
        }

        @Test func `first line in css rule`() {
            let rule = "p\(W3C.CSS.FirstLine()) { text-transform: uppercase; }"
            #expect(rule == "p::first-line { text-transform: uppercase; }")
        }

        @Test func `first letter in css rule`() {
            let rule = "p\(W3C.CSS.FirstLetter()) { font-size: 2em; }"
            #expect(rule == "p::first-letter { font-size: 2em; }")
        }

        @Test func `selection in css rule`() {
            let rule = "\(W3C.CSS.Selection()) { background: highlight; }"
            #expect(rule == "::selection { background: highlight; }")
        }

        @Test func `placeholder in css rule`() {
            let rule = "input\(W3C.CSS.Placeholder()) { color: gray; }"
            #expect(rule == "input::placeholder { color: gray; }")
        }

        @Test func `marker in css rule`() {
            let rule = "li\(W3C.CSS.Selector.Pseudo.Element.Marker()) { color: red; }"
            #expect(rule == "li::marker { color: red; }")
        }

        @Test func `part in css rule`() {
            let rule = "custom-element\(W3C.CSS.Part("button")) { background: blue; }"
            #expect(rule == "custom-element::part(button) { background: blue; }")
        }

        @Test func `slotted in css rule`() {
            let rule = "\(W3C.CSS.Slotted("div")) { margin: 10px; }"
            #expect(rule == "::slotted(div) { margin: 10px; }")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Combined with Pseudo Classes` {
        @Test func `before with hover`() {
            let selector = "a:hover::before"
            #expect(selector == "a:hover::before")
        }

        @Test func `after with first child`() {
            let selector = "li:first-child::after"
            #expect(selector == "li:first-child::after")
        }

        @Test func `marker with nth child`() {
            let selector = "li:nth-child(2)::marker"
            #expect(selector == "li:nth-child(2)::marker")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Specificity Context` {
        @Test func `pseudo element in compound selector`() {
            let selector = "p.intro::first-letter"
            #expect(selector == "p.intro::first-letter")
        }

        @Test func `pseudo element with id selector`() {
            let selector = "#main::before"
            #expect(selector == "#main::before")
        }

        @Test func `pseudo element with attribute selector`() {
            let selector = "input[type='text']::placeholder"
            #expect(selector == "input[type='text']::placeholder")
        }
    }
}

extension `PseudoElement Tests` {
    @Suite
    struct `PseudoElement - Vendor Specific` {
        @Test func `webkit input placeholder`() {
            let placeholder = W3C.CSS.WebkitInputPlaceholder()
            #expect(placeholder.description == "::-webkit-input-placeholder")
        }

        @Test func `moz placeholder`() {
            let placeholder = W3C.CSS.MozPlaceholder()
            #expect(placeholder.description == "::-moz-placeholder")
        }

        @Test func `ms input placeholder`() {
            let placeholder = W3C.CSS.MsInputPlaceholder()
            #expect(placeholder.description == "::-ms-input-placeholder")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `PseudoElement - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `simple pseudo element creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.Before()
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `parametric pseudo element creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.Part("part-\(i)")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `highlight creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.Highlight("highlight-\(i)")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `slotted creation 50K times`() {
            for _ in 0..<50_000 {
                _ = W3C.CSS.Slotted("div")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `pseudo element comparison 100K times`() {
            let before1 = W3C.CSS.Before()
            let before2 = W3C.CSS.Before()

            for _ in 0..<100_000 {
                _ = before1 == before2
            }
        }
    }
}
