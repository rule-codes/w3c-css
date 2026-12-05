import Testing
import W3C
import W3C_CSS_Shared

@testable import W3C_CSS_Fonts

enum `GenericFamily Tests` {}

extension `GenericFamily Tests` {
    @Suite
    struct `GenericFamily - Traditional Families` {
        @Test(arguments: [
            (W3C.CSS.GenericFamily.serif, "serif"),
            (.sansSerif, "sans-serif"),
            (.monospace, "monospace"),
            (.cursive, "cursive"),
            (.fantasy, "fantasy"),
        ])
        func `traditional generic families have correct raw values`(
            family: W3C.CSS.GenericFamily,
            expected: String
        ) {
            #expect(family.rawValue == expected)
            #expect(family.description == expected)
        }
    }
}

extension `GenericFamily Tests` {
    @Suite
    struct `GenericFamily - UI-Related Families` {
        @Test(arguments: [
            (W3C.CSS.GenericFamily.systemUi, "system-ui"),
            (.uiSerif, "ui-serif"),
            (.uiSansSerif, "ui-sans-serif"),
            (.uiMonospace, "ui-monospace"),
            (.uiRounded, "ui-rounded"),
        ])
        func `UI-related generic families have correct raw values`(
            family: W3C.CSS.GenericFamily,
            expected: String
        ) {
            #expect(family.rawValue == expected)
            #expect(family.description == expected)
        }
    }
}

extension `GenericFamily Tests` {
    @Suite
    struct `GenericFamily - Special Purpose Families` {
        @Test(arguments: [
            (W3C.CSS.GenericFamily.math, "math"),
            (.emoji, "emoji"),
            (.fangsong, "fangsong"),
        ])
        func `special purpose generic families have correct raw values`(
            family: W3C.CSS.GenericFamily,
            expected: String
        ) {
            #expect(family.rawValue == expected)
            #expect(family.description == expected)
        }
    }
}

extension `GenericFamily Tests` {
    @Suite
    struct `GenericFamily - Hashable Conformance` {
        @Test func `equal generic families are equal`() {
            let family1 = W3C.CSS.GenericFamily.sansSerif
            let family2 = W3C.CSS.GenericFamily.sansSerif
            #expect(family1 == family2)
        }

        @Test func `different generic families are not equal`() {
            let sansSerif = W3C.CSS.GenericFamily.sansSerif
            let monospace = W3C.CSS.GenericFamily.monospace
            #expect(sansSerif != monospace)
        }
    }
}

extension `GenericFamily Tests` {
    @Suite
    struct `GenericFamily - RawRepresentable Conformance` {
        @Test(arguments: [
            ("serif", W3C.CSS.GenericFamily.serif),
            ("sans-serif", .sansSerif),
            ("monospace", .monospace),
            ("system-ui", .systemUi),
            ("ui-serif", .uiSerif),
            ("math", .math),
        ])
        func `generic family can be created from raw value`(rawValue: String, expected: W3C.CSS.GenericFamily) {
            #expect(W3C.CSS.GenericFamily(rawValue: rawValue) == expected)
        }

        @Test func `invalid raw value returns nil`() {
            #expect(W3C.CSS.GenericFamily(rawValue: "invalid") == nil)
        }
    }
}

extension `GenericFamily Tests` {
    @Suite
    struct `GenericFamily - CSS Specification` {
        @Test func `traditional families match CSS specification`() {

            #expect(W3C.CSS.GenericFamily.serif.description == "serif")

            #expect(W3C.CSS.GenericFamily.sansSerif.description == "sans-serif")

            #expect(W3C.CSS.GenericFamily.monospace.description == "monospace")

            #expect(W3C.CSS.GenericFamily.cursive.description == "cursive")

            #expect(W3C.CSS.GenericFamily.fantasy.description == "fantasy")
        }

        @Test func `UI families match CSS specification`() {

            #expect(W3C.CSS.GenericFamily.systemUi.description == "system-ui")

            #expect(W3C.CSS.GenericFamily.uiSerif.description == "ui-serif")

            #expect(W3C.CSS.GenericFamily.uiSansSerif.description == "ui-sans-serif")

            #expect(W3C.CSS.GenericFamily.uiMonospace.description == "ui-monospace")

            #expect(W3C.CSS.GenericFamily.uiRounded.description == "ui-rounded")
        }

        @Test func `special purpose families match CSS specification`() {

            #expect(W3C.CSS.GenericFamily.math.description == "math")

            #expect(W3C.CSS.GenericFamily.emoji.description == "emoji")

            #expect(W3C.CSS.GenericFamily.fangsong.description == "fangsong")
        }
    }
}

extension `GenericFamily Tests` {
    @Suite
    struct `GenericFamily - CSS Property Usage` {
        @Test func `single generic family in font-family property`() {
            let monoFont = "font-family: \(W3C.CSS.GenericFamily.monospace)"
            #expect(monoFont == "font-family: monospace")
        }

        @Test func `generic family as fallback in font-family property`() {
            let fontsWithFallback = "font-family: 'Helvetica Neue', \(W3C.CSS.GenericFamily.sansSerif)"
            #expect(fontsWithFallback == "font-family: 'Helvetica Neue', sans-serif")
        }

        @Test func `multiple generic families in font-family property`() {
            let multipleFonts = "font-family: \(W3C.CSS.GenericFamily.uiSansSerif), \(W3C.CSS.GenericFamily.sansSerif)"
            #expect(multipleFonts == "font-family: ui-sans-serif, sans-serif")
        }

        @Test func `system UI font stack`() {
            let systemStack = "font-family: \(W3C.CSS.GenericFamily.systemUi), \(W3C.CSS.GenericFamily.sansSerif)"
            #expect(systemStack == "font-family: system-ui, sans-serif")
        }
    }
}

extension `GenericFamily Tests` {
    @Suite
    struct `GenericFamily - Edge Cases` {
        @Test func `all traditional families are distinct`() {
            let traditionalFamilies: [W3C.CSS.GenericFamily] = [
                .serif, .sansSerif, .monospace, .cursive, .fantasy,
            ]
            for i in traditionalFamilies.indices {
                for j in traditionalFamilies.indices where i != j {
                    #expect(traditionalFamilies[i] != traditionalFamilies[j])
                }
            }
        }

        @Test func `all UI families are distinct`() {
            let uiFamilies: [W3C.CSS.GenericFamily] = [
                .systemUi, .uiSerif, .uiSansSerif, .uiMonospace, .uiRounded,
            ]
            for i in uiFamilies.indices {
                for j in uiFamilies.indices where i != j {
                    #expect(uiFamilies[i] != uiFamilies[j])
                }
            }
        }

        @Test func `all special purpose families are distinct`() {
            let specialFamilies: [W3C.CSS.GenericFamily] = [.math, .emoji, .fangsong]
            for i in specialFamilies.indices {
                for j in specialFamilies.indices where i != j {
                    #expect(specialFamilies[i] != specialFamilies[j])
                }
            }
        }

        @Test func `raw values contain no uppercase characters`() {
            let allFamilies: [W3C.CSS.GenericFamily] = [
                .serif, .sansSerif, .monospace, .cursive, .fantasy,
                .systemUi, .uiSerif, .uiSansSerif, .uiMonospace, .uiRounded,
                .math, .emoji, .fangsong,
            ]
            for genericFamily in allFamilies {
                #expect(!genericFamily.rawValue.contains(where: { $0.isUppercase }))
            }
        }
    }
}

extension `GenericFamily Tests` {
    @Suite
    struct `GenericFamily - Common Font Stacks` {
        @Test func `modern system font stack`() {

            let modernStack = "\(W3C.CSS.GenericFamily.systemUi), \(W3C.CSS.GenericFamily.sansSerif)"
            #expect(modernStack == "system-ui, sans-serif")
        }

        @Test func `monospace code font stack`() {

            let codeStack = "\(W3C.CSS.GenericFamily.uiMonospace), \(W3C.CSS.GenericFamily.monospace)"
            #expect(codeStack == "ui-monospace, monospace")
        }

        @Test func `serif reading font stack`() {

            let serifStack = "\(W3C.CSS.GenericFamily.uiSerif), \(W3C.CSS.GenericFamily.serif)"
            #expect(serifStack == "ui-serif, serif")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `GenericFamily - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `generic family raw value access 100K times`() {
            let families: [W3C.CSS.GenericFamily] = [
                .serif, .sansSerif, .monospace, .systemUi, .math,
            ]
            (0..<100_000).forEach { i in
                _ = families[i % families.count].rawValue
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `generic family description generation 100K times`() {
            let family = W3C.CSS.GenericFamily.sansSerif
            for _ in 0..<100_000 {
                _ = family.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `generic family comparison 100K times`() {
            let sansSerif = W3C.CSS.GenericFamily.sansSerif
            let families: [W3C.CSS.GenericFamily] = [
                .serif, .sansSerif, .monospace, .systemUi, .math,
            ]
            (0..<100_000).forEach { i in
                _ = families[i % families.count] == sansSerif
            }
        }
    }
}
