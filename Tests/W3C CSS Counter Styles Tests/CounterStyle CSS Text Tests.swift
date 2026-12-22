import Cardinal
import Testing
import W3C_CSS
import W3C_CSS_Counter_Styles
import W3C_CSS_Syntax

extension W3C.CSS.CounterStyle {
    @Suite struct Descriptors {
        @Test func `additive-symbols is a comma separated list of weight and symbol`() {
            let style = W3C.CSS.CounterStyle("roman").additiveSymbols([(10, "X"), (5, "V"), (1, "I")])
            #expect(style.description == #"@counter-style roman { additive-symbols: 10 "X", 5 "V", 1 "I"; }"#)
        }

        @Test func `negative and prefix are strings`() {
            let style = W3C.CSS.CounterStyle("signed").negative(prefix: "(", suffix: ")").prefix("#")
            #expect(style.description == ##"@counter-style signed { negative: "(" ")"; prefix: "#"; }"##)
        }

        @Test func `pad is a length then a symbol`() {
            let length: Cardinal = 3
            let style = W3C.CSS.CounterStyle("padded").pad(length: length, symbol: "0")
            #expect(style.description == #"@counter-style padded { pad: 3 "0"; }"#)
        }

        @Test func `range takes two bounds or auto`() {
            let style = W3C.CSS.CounterStyle("bounded")
            #expect(style.range(.specific(min: 1, max: 10)).description == "@counter-style bounded { range: 1 10; }")
            #expect(style.range(.auto).description == "@counter-style bounded { range: auto; }")
            #expect(style.range(.infinite).description == "@counter-style bounded { range: infinite infinite; }")
        }

        @Test(
            arguments: [
                (W3C.CSS.CounterStyle.SpeakAs.auto, "auto"),
                (W3C.CSS.CounterStyle.SpeakAs.bullets, "bullets"),
                (W3C.CSS.CounterStyle.SpeakAs.numbers, "numbers"),
                (W3C.CSS.CounterStyle.SpeakAs.words, "words"),
                (W3C.CSS.CounterStyle.SpeakAs.spellOut, "spell-out"),
                (W3C.CSS.CounterStyle.SpeakAs.counterStyle("thumbs"), "thumbs"),
            ]
        )
        func `speak-as is a keyword or a counter style name`(value: W3C.CSS.CounterStyle.SpeakAs, expected: String) {
            let style = W3C.CSS.CounterStyle("spoken").speakAs(value)
            #expect(style.description == "@counter-style spoken { speak-as: \(expected); }")
        }

        @Test func `fallback names another counter style`() {
            let style = W3C.CSS.CounterStyle("short").fallback("decimal")
            #expect(style.description == "@counter-style short { fallback: decimal; }")
        }

        @Test func `a range is written the same as its raw value`() {
            #expect(W3C.CSS.CounterStyle.Range.specific(min: -5, max: 5).description == "-5 5")
            #expect(W3C.CSS.CounterStyle.Range.specific(min: -5, max: 5).rawValue == "-5 5")
            #expect(W3C.CSS.CounterStyle.Range.auto.rawValue == "auto")
        }
    }
}
