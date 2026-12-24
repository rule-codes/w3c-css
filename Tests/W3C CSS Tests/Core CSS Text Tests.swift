import Testing
import W3C_CSS

@Suite struct `Core CSS Text Tests` {
    @Test func `keyword properties write their keywords`() {
        let visibility: [W3C.CSS.BackfaceVisibility] = [.visible, .hidden, .global(.unset)]
        #expect(visibility.map(\.description) == ["visible", "hidden", "unset"])

        let breaks: [W3C.CSS.BoxDecorationBreak] = [.slice, .clone, .global(.initial)]
        #expect(breaks.map(\.description) == ["slice", "clone", "initial"])

        let bidi: [W3C.CSS.UnicodeBidi] = [.normal, .embed, .bidiOverride, .isolate, .isolateOverride, .plaintext, .global(.revert)]
        #expect(bidi.map(\.description) == ["normal", "embed", "bidi-override", "isolate", "isolate-override", "plaintext", "revert"])
    }

    @Test func `a baseline position names which baseline`() {
        #expect(W3C.CSS.BaselinePosition.baseline(W3C.CSS.BaselinePosition.FirstLast.first).description == "first baseline")
        #expect(W3C.CSS.BaselinePosition.baseline(W3C.CSS.BaselinePosition.FirstLast.last).description == "last baseline")
    }

    @Test func `quote pairs write opening and closing strings`() {
        #expect(W3C.CSS.Quotes.singleQuotes.description == #""'" "'""#)
        #expect(W3C.CSS.Quotes.englishNestedQuotes.description == #""\"" "\"" "'" "'""#)
        #expect(W3C.CSS.Quotes.germanQuotes.description == #""„" "“""#)
    }

    @Test func `a declaration is serialized with its importance`() {
        var plain: [Byte] = []
        W3C.CSS.Declaration.serialize(.init(name: "color", value: "red"), into: &plain)
        #expect(String(decoding: plain, as: UTF8.self) == "color:red")

        var important: [Byte] = []
        W3C.CSS.Declaration.serialize(.init(name: "color", value: "red", isImportant: true), into: &important)
        #expect(String(decoding: important, as: UTF8.self) == "color:red!important")
    }

    @Test func `an important property keeps its name and value`() {
        let hidden = W3C.CSS.Important(W3C.CSS.BackfaceVisibility.hidden)
        #expect(W3C.CSS.Important<W3C.CSS.BackfaceVisibility>.property == "backface-visibility")
        #expect(hidden.description == "hidden")
        #expect(hidden.declaration.description == "backface-visibility:hidden!important")
        let inherited = W3C.CSS.Important<W3C.CSS.BackfaceVisibility>.global(.inherit)
        #expect(inherited.declaration.description == "backface-visibility:inherit!important")
    }

    @Test func `a property is made from a css-wide keyword`() {
        let visibility = W3C.CSS.BackfaceVisibility(W3C.CSS.Global.revertLayer)
        #expect(visibility == .global(.revertLayer))
        #expect(visibility.declaration.description == "backface-visibility:revert-layer")
    }

    @Test func `a value or a css-wide keyword`() {
        let value = W3C.CSS.WithGlobal<Int>(3)
        let keyword = W3C.CSS.WithGlobal<Int>(W3C.CSS.Global.unset)
        #expect(value.description == "3")
        #expect(keyword.description == "unset")

        let doubled: W3C.CSS.WithGlobal<Int> = value.map { number in number * 2 }
        let kept: W3C.CSS.WithGlobal<Int> = keyword.map { number in number * 2 }
        #expect(doubled.description == "6")
        #expect(kept.description == "unset")

        let replaced: W3C.CSS.WithGlobal<Int> = value.flatMap { _ in W3C.CSS.WithGlobal<Int>.global(.initial) }
        let passed: W3C.CSS.WithGlobal<Int> = keyword.flatMap { number in W3C.CSS.WithGlobal<Int>.value(number) }
        #expect(replaced.description == "initial")
        #expect(passed.description == "unset")
    }
}
