public import W3C_CSS_Shared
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
        fontFace = fontFace.setting("src", sources.map { $0.description }.joined(separator: ", "))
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
        let settingsString = settings.map { "\(W3C.CSSOM.String($0.0)) \($0.1)" }.joined(separator: ", ")
        fontFace = fontFace.setting("font-feature-settings", settingsString)
        return fontFace
    }

    public func fontVariationSettings(_ settings: [(String, Int)]) -> W3C.CSS.FontFace {
        var fontFace = self
        let settingsString = settings.map { "\(W3C.CSSOM.String($0.0)) \($0.1)" }.joined(separator: ", ")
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

extension W3C.CSS.FontFace {

    public enum Source: CustomStringConvertible {

        case local(String)

        case url(String, format: String? = nil, tech: String? = nil)
    }

    public enum FontDisplay: String, Hashable, Sendable {

        case auto

        case block

        case swap

        case fallback

        case optional
    }

    public enum FontWeight: CustomStringConvertible, Hashable, Sendable {

        case value(Int)

        case range(Int, Int)

        case normal

        case bold
    }

    public enum FontStyle: CustomStringConvertible, Hashable, Sendable {

        case normal

        case italic

        case oblique(Int? = nil)

        case obliqueRange(Int, Int)
    }

    public enum FontStretch: CustomStringConvertible, Hashable, Sendable {

        case value(Int)

        case range(Int, Int)

        case normal

        case ultraCondensed

        case extraCondensed

        case condensed

        case semiCondensed

        case semiExpanded

        case expanded

        case extraExpanded

        case ultraExpanded
    }
}

extension W3C.CSS.FontFace.Source {
    public var description: String {
        switch self {
        case .local(let name):
            return W3C.CSSOM.Local(name).description

        case .url(let url, let format, let tech):
            var result = W3C.CSSOM.Url(url).description
            if let format {
                result += " format(\(W3C.CSSOM.String(format)))"
            }
            if let tech {
                result += " tech(\(tech))"
            }
            return result
        }
    }
}

extension W3C.CSS.FontFace.FontWeight {
    public var description: String {
        switch self {
        case .value(let value):
            return String(value)

        case .range(let min, let max):
            return "\(min) \(max)"

        case .normal:
            return "normal"

        case .bold:
            return "bold"
        }
    }
}

extension W3C.CSS.FontFace.FontStyle {
    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .italic:
            return "italic"

        case .oblique(let angle):
            if let angle {
                return "oblique \(angle)deg"
            }
            return "oblique"

        case .obliqueRange(let min, let max):
            return "oblique \(min)deg \(max)deg"
        }
    }
}

extension W3C.CSS.FontFace.FontStretch {
    public var description: String {
        switch self {
        case .value(let value):
            return "\(value)%"

        case .range(let min, let max):
            return "\(min)% \(max)%"

        case .normal:
            return "normal"

        case .ultraCondensed:
            return "ultra-condensed"

        case .extraCondensed:
            return "extra-condensed"

        case .condensed:
            return "condensed"

        case .semiCondensed:
            return "semi-condensed"

        case .semiExpanded:
            return "semi-expanded"

        case .expanded:
            return "expanded"

        case .extraExpanded:
            return "extra-expanded"

        case .ultraExpanded:
            return "ultra-expanded"
        }
    }
}
