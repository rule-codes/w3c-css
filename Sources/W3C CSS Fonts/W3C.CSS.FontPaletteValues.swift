public import Ordinal
public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS {
    /// The `@font-palette-values` rule (CSS Fonts Level 4, section 9.1): a palette's name and its descriptors.
    public struct FontPaletteValues: DescriptorRule {
        public var name: W3C.CSSOM.DashedIdent
        public var descriptors: [Declaration] = []

        public init(_ name: W3C.CSSOM.DashedIdent) {
            self.name = name
        }

        public init(_ name: String) {
            self.init(W3C.CSSOM.DashedIdent(name))
        }
    }
}

extension W3C.CSS.FontPaletteValues {
    public static let identifier: String = "font-palette-values"

    public var prelude: String { name.description }

    public func fontFamily(_ family: String) -> W3C.CSS.FontPaletteValues {
        var palette = self
        palette = palette.setting("font-family", W3C.CSSOM.String(family).description)
        return palette
    }

    /// The palette at `index` in the font, counted from 0.
    public func basePalette(_ index: Ordinal) -> W3C.CSS.FontPaletteValues {
        var palette = self
        palette = palette.setting("base-palette", index.description)
        return palette
    }

    @available(*, deprecated, message: "rewrite: basePalette(Ordinal(UInt(clamping: $0)))")
    @_disfavoredOverload
    public func basePalette(_ index: some BinaryInteger) -> W3C.CSS.FontPaletteValues {
        var palette = self
        palette = palette.setting("base-palette", String(index))
        return palette
    }

    public func basePalette(_ name: String) -> W3C.CSS.FontPaletteValues {
        var palette = self
        palette = palette.setting("base-palette", W3C.CSSOM.Ident(name).description)
        return palette
    }

    public func overrideColors(_ colors: [(Int, W3C.CSS.Color)]) -> W3C.CSS.FontPaletteValues {
        var palette = self
        let colorString =
            colors
            .map { "\($0.0) \($0.1)" }
            .joined(separator: ", ")

        if !colorString.isEmpty {
            palette = palette.setting("override-colors", colorString)
        }
        return palette
    }
}
