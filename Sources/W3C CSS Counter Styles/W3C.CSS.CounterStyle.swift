public import Cardinal
public import W3C_CSS_Shared
public import W3C_CSS_Syntax

extension W3C.CSS {
    /// The `@counter-style` rule (CSS Counter Styles Level 3, section 3): a counter style's name and its
    /// descriptors, in the order set.
    public struct CounterStyle: DescriptorRule {
        public var name: String
        public var descriptors: [Declaration] = []

        public init(_ name: String) {
            self.name = name
        }
    }
}

extension W3C.CSS.CounterStyle {
    public static let identifier: String = "counter-style"

    public var prelude: String { W3C.CSSOM.Ident(name).description }

    public func system(_ system: System) -> W3C.CSS.CounterStyle {
        var style = self
        style = style.setting("system", system.rawValue)
        return style
    }

    public func symbols(_ symbols: [String]) -> W3C.CSS.CounterStyle {
        var style = self
        style = style.setting("symbols", symbols.map { W3C.CSSOM.String($0).description }.joined(separator: " "))
        return style
    }

    public func additiveSymbols(_ symbols: [(Int, String)]) -> W3C.CSS.CounterStyle {
        var style = self
        let symbolString =
            symbols
            .map { "\($0.0) \(W3C.CSSOM.String($0.1))" }
            .joined(separator: " ")
        style = style.setting("additive-symbols", symbolString)
        return style
    }

    public func negative(prefix: String, suffix: String = "") -> W3C.CSS.CounterStyle {
        var style = self
        style = style.setting("negative", "\(W3C.CSSOM.String(prefix)) \(W3C.CSSOM.String(suffix))")
        return style
    }

    public func prefix(_ prefix: String) -> W3C.CSS.CounterStyle {
        var style = self
        style = style.setting("prefix", W3C.CSSOM.String(prefix).description)
        return style
    }

    public func suffix(_ suffix: String) -> W3C.CSS.CounterStyle {
        var style = self
        style = style.setting("suffix", W3C.CSSOM.String(suffix).description)
        return style
    }

    public func range(_ range: Range) -> W3C.CSS.CounterStyle {
        var style = self
        style = style.setting("range", range.description)
        return style
    }

    public func pad(length: Cardinal, symbol: String) -> W3C.CSS.CounterStyle {
        var style = self
        style = style.setting("pad", "\(length) \(W3C.CSSOM.String(symbol))")
        return style
    }

    @available(*, deprecated, message: "rewrite: pad(length: Cardinal(UInt(clamping: $0)), symbol: $1)")
    @_disfavoredOverload
    public func pad(length: some BinaryInteger, symbol: String) -> W3C.CSS.CounterStyle {
        var style = self
        style = style.setting("pad", "\(length) \(W3C.CSSOM.String(symbol))")
        return style
    }

    public func speakAs(_ speakAs: SpeakAs) -> W3C.CSS.CounterStyle {
        var style = self
        style = style.setting("speak-as", speakAs.rawValue)
        return style
    }

    public func fallback(_ fallback: String) -> W3C.CSS.CounterStyle {
        var style = self
        style = style.setting("fallback", W3C.CSSOM.Ident(fallback).description)
        return style
    }
}
