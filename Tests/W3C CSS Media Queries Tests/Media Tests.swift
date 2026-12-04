import Testing
public import W3C
public import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Media_Queries

enum `Media Tests` {}

extension `Media Tests` {
    @Suite
    struct `Media - Initialization` {
        @Test func `media type initialization creates correct raw values`() {
            let mediaScreen = W3C.CSS.Media(.screen)
            #expect(mediaScreen.rawValue == "@media screen")

            let mediaPrint = W3C.CSS.Media(.print)
            #expect(mediaPrint.rawValue == "@media print")

            let mediaAll = W3C.CSS.Media(.all)
            #expect(mediaAll.rawValue == "@media all")
        }

        @Test func `static media type properties create correct raw values`() {
            #expect(W3C.CSS.Media.screen.rawValue == "@media screen")
            #expect(W3C.CSS.Media.print.rawValue == "@media print")
            #expect(W3C.CSS.Media.all.rawValue == "@media all")
        }

    }
}

extension `Media Tests` {
    @Suite
    struct `Media - Feature Queries` {
        @Test(arguments: [
            (W3C.CSS.Media.width(.px(100)), "@media (width: 100px)"),
            (W3C.CSS.Media.minWidth(.em(1.5)), "@media (min-width: 1.5em)"),
            (W3C.CSS.Media.maxWidth(.percentage(80)), "@media (max-width: 80%)"),
        ])
        func `width feature methods create correct media queries`(
            media: W3C.CSS.Media,
            expected: String
        ) {
            #expect(media.rawValue == expected)
        }

        @Test(arguments: [
            (W3C.CSS.Media.height(.px(100)), "@media (height: 100px)"),
            (W3C.CSS.Media.minHeight(.em(1.5)), "@media (min-height: 1.5em)"),
            (W3C.CSS.Media.maxHeight(.percentage(80)), "@media (max-height: 80%)"),
        ])
        func `height feature methods create correct media queries`(
            media: W3C.CSS.Media,
            expected: String
        ) {
            #expect(media.rawValue == expected)
        }

        @Test(arguments: [
            (W3C.CSS.Media.aspectRatio(16, 9), "@media (aspect-ratio: 16 / 9)"),
            (W3C.CSS.Media.minAspectRatio(1, 1), "@media (min-aspect-ratio: 1 / 1)"),
            (W3C.CSS.Media.maxAspectRatio(21, 9), "@media (max-aspect-ratio: 21 / 9)"),
        ])
        func `aspect ratio feature methods create correct media queries`(
            media: W3C.CSS.Media,
            expected: String
        ) {
            #expect(media.rawValue == expected)
        }

        @Test(arguments: [
            (W3C.CSS.Media.orientation(.portrait), "@media (orientation: portrait)"),
            (W3C.CSS.Media.orientation(.landscape), "@media (orientation: landscape)"),
        ])
        func `orientation feature methods create correct media queries`(
            media: W3C.CSS.Media,
            expected: String
        ) {
            #expect(media.rawValue == expected)
        }
    }
}

extension `Media Tests` {
    @Suite
    struct `Media - User Preference Queries` {
        @Test(arguments: [
            (W3C.CSS.Media.prefersColorScheme(.dark), "@media (prefers-color-scheme: dark)"),
            (W3C.CSS.Media.prefersColorScheme(.light), "@media (prefers-color-scheme: light)"),
        ])
        func `color scheme preference queries`(
            media: W3C.CSS.Media,
            expected: String
        ) {
            #expect(media.rawValue == expected)
        }

        @Test func `reduced motion preference queries`() {
            #expect(W3C.CSS.Media.prefersReducedMotion().rawValue == "@media (prefers-reduced-motion: reduce)")
            #expect(
                W3C.CSS.Media.prefersReducedMotion(.noPreference).rawValue
                    == "@media (prefers-reduced-motion: no-preference)"
            )
        }

        @Test(arguments: [
            (W3C.CSS.Media.prefersContrast(.more), "@media (prefers-contrast: more)"),
            (W3C.CSS.Media.prefersContrast(.less), "@media (prefers-contrast: less)"),
        ])
        func `contrast preference queries`(
            media: W3C.CSS.Media,
            expected: String
        ) {
            #expect(media.rawValue == expected)
        }
    }
}

extension `Media Tests` {
    @Suite
    struct `Media - Resolution Queries` {
        @Test func `resolution feature methods create correct media queries`() throws {
            #expect(W3C.CSS.Media.resolution(W3C.CSS.Resolution.dpi(300)).rawValue == "@media (resolution: 300dpi)")
            #expect(
                W3C.CSS.Media.minResolution(W3C.CSS.Resolution.dppx(2)).rawValue == "@media (min-resolution: 2dppx)"
            )
        }
    }
}

extension `Media Tests` {
    @Suite
    struct `Media - AND Operator` {
        @Test func `combines media query with feature correctly`() {
            let media = W3C.CSS.Media.screen.and(W3C.CSS.Media.maxWidth(.px(500)))
            #expect(media.rawValue == "@media screen and (max-width: 500px)")
        }

        @Test func `chains multiple conditions`() {
            let complexMedia = W3C.CSS.Media.screen
                .and(W3C.CSS.Media.minWidth(.px(300)))
                .and(W3C.CSS.Media.maxWidth(.px(800)))
                .and(W3C.CSS.Media.orientation(.landscape))

            #expect(
                complexMedia.rawValue
                    == "@media screen and (min-width: 300px) and (max-width: 800px) and (orientation: landscape)"
            )
        }

        @Test func `works with predefined queries`() {
            let media = W3C.CSS.Media.desktop.and(W3C.CSS.Media.prefersColorScheme(.dark))
            #expect(
                media.rawValue
                    == "@media only screen and (min-width: 832px) and (prefers-color-scheme: dark)"
            )
        }

        @Test func `works with only keyword queries`() {
            let onlyScreen = W3C.CSS.Media.screen.only()
            let media = onlyScreen.and(W3C.CSS.Media.maxWidth(.px(500)))
            #expect(media.rawValue == "@media only screen and (max-width: 500px)")
        }
    }
}

extension `Media Tests` {
    @Suite
    struct `Media - NOT Operator` {
        @Test func `negates media query correctly`() {
            let media = W3C.CSS.Media.print.not()
            #expect(media.rawValue == "@media not print")
        }

        @Test func `negates complex media query`() {
            let complexMedia = W3C.CSS.Media.screen
                .and(W3C.CSS.Media.maxWidth(.px(500)))
                .not()

            #expect(complexMedia.rawValue == "@media not screen and (max-width: 500px)")
        }
    }
}

extension `Media Tests` {
    @Suite
    struct `Media - ONLY Operator` {
        @Test func `applies only to media query`() {
            let media = W3C.CSS.Media.screen.only()
            #expect(media.rawValue == "@media only screen")
        }
    }
}

extension `Media Tests` {
    @Suite
    struct `Media - OR Operator` {
        @Test func `combines media queries with comma`() {
            let media = W3C.CSS.Media.screen.or(W3C.CSS.Media.print)
            #expect(media.rawValue == "@media screen, print")
        }

        @Test func `combines complex queries`() {
            let complexMedia = W3C.CSS.Media.screen
                .and(W3C.CSS.Media.maxWidth(.px(500)))
                .or(W3C.CSS.Media.print)

            #expect(complexMedia.rawValue == "@media screen and (max-width: 500px), print")
        }
    }
}

extension `Media Tests` {
    @Suite
    struct `Media - Operator Overloads` {
        @Test func `ampersand combines with and`() {
            let media = W3C.CSS.Media.screen && W3C.CSS.Media.maxWidth(.px(500))
            #expect(media.rawValue == "@media screen and (max-width: 500px)")
        }

        @Test func `pipe combines with or`() {
            let media = W3C.CSS.Media.screen || W3C.CSS.Media.print
            #expect(media.rawValue == "@media screen, print")
        }

        @Test func `exclamation negates`() {
            let media = !W3C.CSS.Media.print
            #expect(media.rawValue == "@media not print")
        }
    }
}

extension `Media Tests` {
    @Suite
    struct `Media - Complex Queries` {
        @Test func `complex queries with functions`() {
            let complexQuery = W3C.CSS.Media.screen
                .and(W3C.CSS.Media.minWidth(.px(768)))
                .and(W3C.CSS.Media.maxWidth(.px(1200)))
                .and(W3C.CSS.Media.orientation(.landscape))
                .and(W3C.CSS.Media.prefersReducedMotion())

            #expect(
                complexQuery.rawValue
                    == "@media screen and (min-width: 768px) and (max-width: 1200px) and (orientation: landscape) and (prefers-reduced-motion: reduce)"
            )
        }

        @Test func `complex queries with operators`() {
            let complexQueryWithOperators =
                W3C.CSS.Media.screen
                && W3C.CSS.Media.minWidth(.px(768))
                && W3C.CSS.Media.maxWidth(.px(1200))
                && W3C.CSS.Media.orientation(.landscape)
                && W3C.CSS.Media.prefersReducedMotion()

            #expect(
                complexQueryWithOperators.rawValue
                    == "@media screen and (min-width: 768px) and (max-width: 1200px) and (orientation: landscape) and (prefers-reduced-motion: reduce)"
            )
        }

        @Test func `combined or and and operators`() {
            let combinedQuery =
                (W3C.CSS.Media.screen && W3C.CSS.Media.minWidth(.px(992)))
                || (W3C.CSS.Media.print && W3C.CSS.Media.orientation(.portrait))

            #expect(
                combinedQuery.rawValue
                    == "@media screen and (min-width: 992px), print and (orientation: portrait)"
            )
        }

        @Test func `combined not and and operators`() {
            let negatedQuery = !(W3C.CSS.Media.screen && W3C.CSS.Media.maxWidth(.px(600)))

            #expect(negatedQuery.rawValue == "@media not screen and (max-width: 600px)")
        }

        @Test func `chained mixed queries`() {
            let result = W3C.CSS.Media.desktop
                .and(W3C.CSS.Media.prefersColorScheme(.dark))
                .and(W3C.CSS.Media.prefersReducedMotion())

            #expect(
                result.rawValue
                    == "@media only screen and (min-width: 832px) and (prefers-color-scheme: dark) and (prefers-reduced-motion: reduce)"
            )
        }
    }
}

extension `Media Tests` {
    @Suite
    struct `Media - Predefined Queries` {
        @Test func `predefined viewport queries`() {
            #expect(W3C.CSS.Media.desktop.rawValue == "@media only screen and (min-width: 832px)")
            #expect(W3C.CSS.Media.mobile.rawValue == "@media only screen and (max-width: 831px)")
            #expect(
                W3C.CSS.Media.tablet.rawValue
                    == "@media only screen and (min-width: 768px) and (max-width: 1024px)"
            )
        }

        @Test func `predefined orientation queries`() {
            #expect(W3C.CSS.Media.landscape.rawValue == "@media (orientation: landscape)")
            #expect(W3C.CSS.Media.portrait.rawValue == "@media (orientation: portrait)")
        }

        @Test func `predefined feature queries`() {
            #expect(W3C.CSS.Media.dark.rawValue == "@media (prefers-color-scheme: dark)")
            #expect(W3C.CSS.Media.hover.rawValue == "@media (hover: hover)")
            #expect(W3C.CSS.Media.reducedMotion.rawValue == "@media (prefers-reduced-motion: reduce)")
        }

        @Test func `predefined device queries`() {
            #expect(
                W3C.CSS.Media.retina.rawValue
                    == "@media (min-resolution: 2dppx)"
            )
            #expect(W3C.CSS.Media.smallMobile.rawValue == "@media only screen and (max-width: 320px)")
            #expect(
                W3C.CSS.Media.largeMobile.rawValue
                    == "@media only screen and (min-width: 321px) and (max-width: 767px)"
            )
            #expect(W3C.CSS.Media.largeDesktop.rawValue == "@media only screen and (min-width: 1200px)")
        }
    }
}

extension `Media Tests` {
    @Suite
    struct `Media - Edge Cases` {
        @Test func `extreme dimension values`() {
            let extreme = W3C.CSS.Media.minWidth(.px(999999))
            #expect(extreme.rawValue == "@media (min-width: 999999px)")
        }

        @Test func `zero dimension values`() {
            let zero = W3C.CSS.Media.minWidth(.px(0))
            #expect(zero.rawValue == "@media (min-width: 0px)")
        }
    }
}

extension `Media Tests` {
    @Suite
    struct `Media - Hashable Conformance` {
        @Test func `equal media queries are equal`() {
            let media1 = W3C.CSS.Media.screen
            let media2 = W3C.CSS.Media.screen
            #expect(media1 == media2)
        }

        @Test func `different media queries are not equal`() {
            let media1 = W3C.CSS.Media.screen
            let media2 = W3C.CSS.Media.print
            #expect(media1 != media2)
        }

        @Test func `media can be used in set`() {
            let set: Set<W3C.CSS.Media> = [.screen, .print, .screen]
            #expect(set.count == 2)
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `Media - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `media creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.Media.screen
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `media feature query creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.Media.minWidth(.px(i))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `media combination 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.Media.screen && W3C.CSS.Media.minWidth(.px(768))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `complex media query building 10K times`() {
            for _ in 0..<10_000 {
                _ =
                    W3C.CSS.Media.screen
                    && W3C.CSS.Media.minWidth(.px(768))
                    && W3C.CSS.Media.maxWidth(.px(1200))
                    && W3C.CSS.Media.prefersColorScheme(.dark)
            }
        }
    }
}
