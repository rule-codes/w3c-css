public import W3C_CSS
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS {
    /// The `@font-face` rule (CSS Fonts Level 4, section 4): a font's descriptors, in the order set.
    public struct FontFace: DescriptorRule {
        public var descriptors: [Declaration] = []

        public init() {}
    }
}

extension W3C.CSS.FontFace {
    public static let identifier: String = "font-face"

    public var prelude: String { "" }

    public func fontFamily(_ name: String) -> W3C.CSS.FontFace {
        var fontFace = self
        fontFace = fontFace.setting("font-family", W3C.CSSOM.String(name).description)
        return fontFace
    }

    public func src(_ sources: [Source]) -> W3C.CSS.FontFace {
        var fontFace = self
        fontFace = fontFace.setting("src", W3C.CSS.Serialization.joined(sources, separator: ", "))
        return fontFace
    }

    public func fontDisplay(_ display: FontDisplay) -> W3C.CSS.FontFace {
        var fontFace = self
        fontFace = fontFace.setting("font-display", display.rawValue)
        return fontFace
    }

    public func fontWeight(_ weight: FontWeight) -> W3C.CSS.FontFace {
        var fontFace = self
        fontFace = fontFace.setting("font-weight", weight.description)
        return fontFace
    }

    public func fontStyle(_ style: FontStyle) -> W3C.CSS.FontFace {
        var fontFace = self
        fontFace = fontFace.setting("font-style", style.description)
        return fontFace
    }

    public func fontStretch(_ stretch: FontStretch) -> W3C.CSS.FontFace {
        var fontFace = self
        fontFace = fontFace.setting("font-stretch", stretch.description)
        return fontFace
    }

    public func unicodeRange(_ ranges: [String]) -> W3C.CSS.FontFace {
        var fontFace = self
        fontFace = fontFace.setting("unicode-range", ranges.joined(separator: ", "))
        return fontFace
    }

    public func fontFeatureSettings(_ settings: [(String, Int)]) -> W3C.CSS.FontFace {
        var fontFace = self
        let settingsString = W3C.CSS.Serialization.joined(settings, separator: ", ") { "\(W3C.CSSOM.String($0.0)) \($0.1)" }
        fontFace = fontFace.setting("font-feature-settings", settingsString)
        return fontFace
    }

    public func fontVariationSettings(_ settings: [(String, Int)]) -> W3C.CSS.FontFace {
        var fontFace = self
        let settingsString = W3C.CSS.Serialization.joined(settings, separator: ", ") { "\(W3C.CSSOM.String($0.0)) \($0.1)" }
        fontFace = fontFace.setting("font-variation-settings", settingsString)
        return fontFace
    }

    public func ascentOverride(_ value: W3C.CSS.Percentage) -> W3C.CSS.FontFace {
        var fontFace = self
        fontFace = fontFace.setting("ascent-override", value.description)
        return fontFace
    }

    public func descentOverride(_ value: W3C.CSS.Percentage) -> W3C.CSS.FontFace {
        var fontFace = self
        fontFace = fontFace.setting("descent-override", value.description)
        return fontFace
    }

    public func lineGapOverride(_ value: W3C.CSS.Percentage) -> W3C.CSS.FontFace {
        var fontFace = self
        fontFace = fontFace.setting("line-gap-override", value.description)
        return fontFace
    }

    public func sizeAdjust(_ value: W3C.CSS.Percentage) -> W3C.CSS.FontFace {
        var fontFace = self
        fontFace = fontFace.setting("size-adjust", value.description)
        return fontFace
    }
}
