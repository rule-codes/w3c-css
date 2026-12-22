import Testing
import W3C_CSS
import W3C_CSS_Logical
import W3C_CSS_Values

extension W3C.CSS.BlockSize {
    @Suite struct FitContent {
        @Test func `fit-content() takes a length or a percentage`() {
            #expect(W3C.CSS.BlockSize.fitContentPx(100).description == "fit-content(100px)")
            #expect(W3C.CSS.BlockSize.fitContentPercent(W3C.CSS.Percentage(50)).description == "fit-content(50%)")
        }
    }
}

extension W3C.CSS.MaxBlockSize {
    @Suite struct Text {
        @Test func `max-block-size is none, a size or a length`() {
            let whole: W3C.CSS.MaxBlockSize = 100
            let fraction: W3C.CSS.MaxBlockSize = 12.5
            #expect(whole.description == "100px")
            #expect(fraction.description == "12.5px")
            #expect(W3C.CSS.MaxBlockSize.length(.em(2)).description == "2em")
            #expect(W3C.CSS.MaxBlockSize.none.description == "none")
            #expect(W3C.CSS.MaxBlockSize.maxContent.description == "max-content")
            #expect(W3C.CSS.MaxBlockSize.global(.inherit).description == "inherit")
        }
    }
}

extension W3C.CSS.MaxInlineSize {
    @Suite struct Text {
        @Test func `max-inline-size is none, a size or a length`() {
            let whole: W3C.CSS.MaxInlineSize = 100
            let fraction: W3C.CSS.MaxInlineSize = 12.5
            #expect(whole.description == "100px")
            #expect(fraction.description == "12.5px")
            #expect(W3C.CSS.MaxInlineSize.length(.em(2)).description == "2em")
            #expect(W3C.CSS.MaxInlineSize.none.description == "none")
            #expect(W3C.CSS.MaxInlineSize.minContent.description == "min-content")
            #expect(W3C.CSS.MaxInlineSize.global(.initial).description == "initial")
        }
    }
}

extension W3C.CSS.MinBlockSize {
    @Suite struct Text {
        @Test func `min-block-size is a size or a length`() {
            let whole: W3C.CSS.MinBlockSize = 100
            let fraction: W3C.CSS.MinBlockSize = 12.5
            #expect(whole.description == "100px")
            #expect(fraction.description == "12.5px")
            #expect(W3C.CSS.MinBlockSize.length(.rem(3)).description == "3rem")
            #expect(W3C.CSS.MinBlockSize.auto.description == "auto")
            #expect(W3C.CSS.MinBlockSize.fitContent.description == "fit-content")
            #expect(W3C.CSS.MinBlockSize.global(.unset).description == "unset")
        }
    }
}

extension W3C.CSS.MinInlineSize {
    @Suite struct Text {
        @Test func `min-inline-size is a size or a length`() {
            let whole: W3C.CSS.MinInlineSize = 100
            let fraction: W3C.CSS.MinInlineSize = 12.5
            #expect(whole.description == "100px")
            #expect(fraction.description == "12.5px")
            #expect(W3C.CSS.MinInlineSize.length(.rem(3)).description == "3rem")
            #expect(W3C.CSS.MinInlineSize.auto.description == "auto")
            #expect(W3C.CSS.MinInlineSize.maxContent.description == "max-content")
            #expect(W3C.CSS.MinInlineSize.global(.revert).description == "revert")
        }
    }
}
