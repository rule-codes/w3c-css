public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a record of parts; later CSS levels add parts
    public struct Import: AtRule, CustomStringConvertible {
        public var url: W3C.CSSOM.Url

        public var layer: String?

        package var supportsCondition: String?

        package var mediaQueries: String?

        public init(url: W3C.CSSOM.Url) {
            self.url = url
        }

        // swift-linter:disable:next raw concept
        // REASON: A CSS import's url text, written into the rule as a url(); looked at File.Path, RFC_3986.URI and CSSOM's W3C.CSSOM.Url, which this wraps it in.
        public init(_ path: String) {
            self.init(url: W3C.CSSOM.Url(path))
        }
    }
}

extension W3C.CSS.Import {
    public static let identifier: String = "import"

    public static func url(_ url: W3C.CSSOM.Url) -> W3C.CSS.Import {
        W3C.CSS.Import(url: url)
    }

    public var prelude: String {
        var parts = [url.description]
        if let layer {
            parts.append(layer.isEmpty ? "layer" : "layer(\(layer))")
        }
        if let supportsCondition { parts.append("supports(\(supportsCondition))") }
        if let mediaQueries, !mediaQueries.isEmpty { parts.append(mediaQueries) }
        return parts.joined(separator: " ")
    }

    public var rule: W3C.CSS.Rule { .at(.init(Self.identifier, prelude)) }

    public var description: String { rule.description }

    public func layer(_ name: String = "") -> W3C.CSS.Import {
        var copy = self
        copy.layer = name
        return copy
    }
}
