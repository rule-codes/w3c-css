import Testing
import W3C
import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Color

enum `SystemColor Tests` {}

extension `SystemColor Tests` {
    @Suite
    struct `SystemColor - Basic Colors` {
        @Test(arguments: [
            (W3C.CSS.SystemColor.canvas, "Canvas"),
            (.canvasText, "CanvasText"),
            (.buttonBorder, "ButtonBorder"),
            (.buttonFace, "ButtonFace"),
            (.buttonText, "ButtonText"),
        ])
        func `basic system colors render correctly`(
            color: W3C.CSS.SystemColor,
            expected: String
        ) {
            #expect(color.description == expected)
        }
    }
}

extension `SystemColor Tests` {
    @Suite
    struct `SystemColor - Highlight Colors` {
        @Test(arguments: [
            (W3C.CSS.SystemColor.highlight, "Highlight"),
            (.highlightText, "HighlightText"),
            (.selectedItem, "SelectedItem"),
            (.selectedItemText, "SelectedItemText"),
        ])
        func `highlight and selection system colors render correctly`(
            color: W3C.CSS.SystemColor,
            expected: String
        ) {
            #expect(color.description == expected)
        }
    }
}

extension `SystemColor Tests` {
    @Suite
    struct `SystemColor - Link Colors` {
        @Test(arguments: [
            (W3C.CSS.SystemColor.linkText, "LinkText"),
            (.activeText, "ActiveText"),
            (.visitedText, "VisitedText"),
        ])
        func `link and text system colors render correctly`(
            color: W3C.CSS.SystemColor,
            expected: String
        ) {
            #expect(color.description == expected)
        }
    }
}

extension `SystemColor Tests` {
    @Suite
    struct `SystemColor - Field Colors` {
        @Test(arguments: [
            (W3C.CSS.SystemColor.field, "Field"),
            (.fieldText, "FieldText"),
        ])
        func `input field system colors render correctly`(
            color: W3C.CSS.SystemColor,
            expected: String
        ) {
            #expect(color.description == expected)
        }
    }
}

extension `SystemColor Tests` {
    @Suite
    struct `SystemColor - Accent Colors` {
        @Test(arguments: [
            (W3C.CSS.SystemColor.accentColor, "AccentColor"),
            (.accentColorText, "AccentColorText"),
        ])
        func `accent system colors render correctly`(
            color: W3C.CSS.SystemColor,
            expected: String
        ) {
            #expect(color.description == expected)
        }
    }
}

extension `SystemColor Tests` {
    @Suite
    struct `SystemColor - Mark Colors` {
        @Test(arguments: [
            (W3C.CSS.SystemColor.mark, "Mark"),
            (.markText, "MarkText"),
        ])
        func `mark system colors render correctly`(
            color: W3C.CSS.SystemColor,
            expected: String
        ) {
            #expect(color.description == expected)
        }
    }
}

extension `SystemColor Tests` {
    @Suite
    struct `SystemColor - Deprecated Colors` {
        @available(*, deprecated, message: "Tests a deprecated value")
        @Test(arguments: [
            (W3C.CSS.SystemColor.activeBorder, "ActiveBorder"),
            (.activeCaption, "ActiveCaption"),
            (.appWorkspace, "AppWorkspace"),
            (.background, "Background"),
            (.buttonHighlight, "ButtonHighlight"),
            (.buttonShadow, "ButtonShadow"),
            (.captionText, "CaptionText"),
        ])
        func `deprecated system colors render correctly`(
            color: W3C.CSS.SystemColor,
            expected: String
        ) {
            #expect(color.description == expected)
        }
    }
}

extension `SystemColor Tests` {
    @Suite
    struct `SystemColor - Raw Value Initialization` {
        @Test(arguments: [
            ("Canvas", "Canvas"),
            ("CanvasText", "CanvasText"),
            ("CustomColor", "CustomColor"),
        ])
        func `raw value initializer works correctly`(
            rawValue: String,
            expected: String
        ) {
            let color = W3C.CSS.SystemColor(rawValue: rawValue)
            #expect(color.rawValue == expected)
            #expect(color.description == expected)
        }

        @Test func `custom system color can be created`() {
            let customColor = W3C.CSS.SystemColor(rawValue: "CustomSystemColor")
            #expect(customColor.rawValue == "CustomSystemColor")
            #expect(customColor.description == "CustomSystemColor")
        }
    }
}

extension `SystemColor Tests` {
    @Suite
    struct `SystemColor - Hashable Conformance` {
        @Test func `equal system colors are equal`() {
            let canvas1 = W3C.CSS.SystemColor.canvas
            let canvas2 = W3C.CSS.SystemColor.canvas
            #expect(canvas1 == canvas2)
        }

        @Test func `different system colors are not equal`() {
            let canvas = W3C.CSS.SystemColor.canvas
            let field = W3C.CSS.SystemColor.field
            #expect(canvas != field)
        }

        @Test(arguments: [
            (W3C.CSS.SystemColor.canvas, W3C.CSS.SystemColor.canvasText),
            (.mark, .markText),
            (.field, .fieldText),
            (.accentColor, .accentColorText),
        ])
        func `different color pairs are not equal`(
            color1: W3C.CSS.SystemColor,
            color2: W3C.CSS.SystemColor
        ) {
            #expect(color1 != color2)
        }
    }
}

extension `SystemColor Tests` {
    @Suite
    struct `SystemColor - Edge Cases` {
        @Test func `empty raw value`() {
            let color = W3C.CSS.SystemColor(rawValue: "")
            let rawValue: String = color.rawValue
            #expect(rawValue.isEmpty)
            #expect(color.description.isEmpty)
        }

        @Test func `raw value with spaces`() {
            let color = W3C.CSS.SystemColor(rawValue: "My Custom Color")
            #expect(color.rawValue == "My Custom Color")
            #expect(color.description == "My Custom Color")
        }

        @Test func `raw value with special characters`() {
            let color = W3C.CSS.SystemColor(rawValue: "Color-2.0")
            #expect(color.rawValue == "Color-2.0")
            #expect(color.description == "Color-2.0")
        }

        @Test func `case sensitivity is preserved`() {
            let color1 = W3C.CSS.SystemColor(rawValue: "canvas")
            let color2 = W3C.CSS.SystemColor(rawValue: "Canvas")
            #expect(color1.rawValue != color2.rawValue)
            #expect(color1 != color2)
        }

        @Test func `description matches raw value`() {
            let predefinedColors = [
                W3C.CSS.SystemColor.canvas, .canvasText, .field, .fieldText,
                .accentColor, .accentColorText, .mark, .markText,
            ]

            for color in predefinedColors {
                #expect(color.description == color.rawValue)
            }
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `SystemColor - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `system color creation from raw value 100K times`() {
            let colors = ["Canvas", "CanvasText", "Field", "FieldText"]

            (0..<100_000).forEach { i in
                let rawValue = colors[i % colors.count]
                _ = W3C.CSS.SystemColor(rawValue: rawValue)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `system color description access 100K times`() {
            let colors = [
                W3C.CSS.SystemColor.canvas, .canvasText, .field, .fieldText,
                .accentColor, .accentColorText, .mark, .markText,
            ]

            (0..<100_000).forEach { i in
                let color = colors[i % colors.count]
                _ = color.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `system color comparison 100K times`() {
            let color1 = W3C.CSS.SystemColor.canvas
            let color2 = W3C.CSS.SystemColor.field

            for _ in 0..<100_000 {
                _ = color1 == color2
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `system color raw value access 100K times`() {
            let colors = [
                W3C.CSS.SystemColor.canvas, .canvasText, .field, .fieldText,
                .accentColor, .accentColorText, .mark, .markText,
            ]

            (0..<100_000).forEach { i in
                let color = colors[i % colors.count]
                _ = color.rawValue
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `custom system color creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.SystemColor(rawValue: "CustomColor\(i % 10)")
            }
        }
    }
}
