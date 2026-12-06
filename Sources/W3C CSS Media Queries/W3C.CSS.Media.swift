public import W3C_CSS
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS {
    /// A media query list (Media Queries Level 4, section 2), the prelude of `@media`. It holds where any one
    /// of its queries holds. Queries and conditions are kept as values and serialized by CSSOM's rules.
    public struct Media: AtRule, CustomStringConvertible {
        public var queries: [Query]

        public init(_ queries: [Query]) {
            self.queries = queries
        }

        public init(_ type: Category) {
            self.init([.type(type)])
        }
    }
}

extension W3C.CSS.Media {
    public static let identifier: String = "media"

    /// The query list as CSSOM serializes it: queries separated by a comma and a space.
    public var prelude: String { W3C.CSS.Serialization.joined(queries, separator: ", ") }

    public var description: String { prelude }

    /// The rule's head: `@media` and the query list.
    public var rawValue: String { "@" + Self.identifier + " " + prelude }

    private static func feature<Value: CustomStringConvertible>(_ name: String, _ value: Value) -> W3C.CSS.Media {
        W3C.CSS.Media([.condition(.feature(name, value.description))])
    }

    /// Where both hold: every query of one joined with every query of the other.
    public func and(_ other: W3C.CSS.Media?) -> W3C.CSS.Media {
        guard let other else { return self }
        return W3C.CSS.Media(queries.flatMap { query in other.queries.map { query.and($0) } })
    }

    /// Where it does not hold: by De Morgan, where none of its queries holds.
    public func not() -> W3C.CSS.Media {
        var result: W3C.CSS.Media?
        for query in queries {
            let negated = W3C.CSS.Media([query.negated])
            result = result?.and(negated) ?? negated
        }
        return result ?? self
    }

    public func only() -> W3C.CSS.Media {
        W3C.CSS.Media(
            queries.map { query in
                guard case .type(let type, nil, let condition) = query else { return query }
                return .type(type, .only, condition)
            }
        )
    }

    /// Where either holds: the two query lists as one.
    public func or(_ other: W3C.CSS.Media?) -> W3C.CSS.Media {
        guard let other else { return self }
        return W3C.CSS.Media(queries + other.queries)
    }

    public static let all = W3C.CSS.Media(.all)
    public static let print = W3C.CSS.Media(.print)
    public static let screen = W3C.CSS.Media(.screen)

    public static let dark = prefersColorScheme(.dark)

    public static let desktop = W3C.CSS.Media([.type(.screen, .only, .feature("min-width", "832px"))])

    public static let mobile = W3C.CSS.Media([.type(.screen, .only, .feature("max-width", "831px"))])

    public static let tablet = W3C.CSS.Media([
        .type(.screen, .only, .and([.feature("min-width", "768px"), .feature("max-width", "1024px")]))
    ])

    public static let landscape = orientation(.landscape)

    public static let portrait = orientation(.portrait)

    /// Two device pixels to a CSS pixel or more (Media Queries Level 4, section 5.3).
    public static let retina = minResolution(.dppx(2))

    public static let smallMobile = W3C.CSS.Media([.type(.screen, .only, .feature("max-width", "320px"))])

    public static let largeMobile = W3C.CSS.Media([
        .type(.screen, .only, .and([.feature("min-width", "321px"), .feature("max-width", "767px")]))
    ])

    public static let largeDesktop = W3C.CSS.Media([.type(.screen, .only, .feature("min-width", "1200px"))])

    public static let hover = feature("hover", "hover")

    public static let reducedMotion = prefersReducedMotion(.reduce)
}

extension W3C.CSS.Media {

    public static func width(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Media {
        feature("width", value)
    }

    public static func minWidth(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Media {
        feature("min-width", value)
    }

    public static func maxWidth(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Media {
        feature("max-width", value)
    }

    public static func height(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Media {
        feature("height", value)
    }

    public static func minHeight(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Media {
        feature("min-height", value)
    }

    public static func maxHeight(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Media {
        feature("max-height", value)
    }

    public static func aspectRatio(_ width: some BinaryInteger, _ height: some BinaryInteger) -> W3C.CSS.Media {
        feature("aspect-ratio", "\(width) / \(height)")
    }

    public static func minAspectRatio(_ width: some BinaryInteger, _ height: some BinaryInteger) -> W3C.CSS.Media {
        feature("min-aspect-ratio", "\(width) / \(height)")
    }

    public static func maxAspectRatio(_ width: some BinaryInteger, _ height: some BinaryInteger) -> W3C.CSS.Media {
        feature("max-aspect-ratio", "\(width) / \(height)")
    }

    public static func orientation(_ value: Orientation) -> W3C.CSS.Media {
        feature("orientation", value.rawValue)
    }

    public static func prefersColorScheme(_ value: ColorScheme) -> W3C.CSS.Media {
        feature("prefers-color-scheme", value.rawValue)
    }

    public static func prefersReducedMotion(_ value: ReducedMotion = .reduce) -> W3C.CSS.Media {
        feature("prefers-reduced-motion", value.rawValue)
    }

    public static func prefersContrast(_ value: Contrast) -> W3C.CSS.Media {
        feature("prefers-contrast", value.rawValue)
    }

    public static func prefersReducedTransparency(_ value: ReducedTransparency = .reduce) -> W3C.CSS.Media {
        feature("prefers-reduced-transparency", value.rawValue)
    }

    public static func forcedColors(_ value: ForcedColors = .active) -> W3C.CSS.Media {
        feature("forced-colors", value.rawValue)
    }

    public static func prefersReducedData(_ value: ReducedData = .reduce) -> W3C.CSS.Media {
        feature("prefers-reduced-data", value.rawValue)
    }

    public static func hover(_ value: HoverCapability) -> W3C.CSS.Media {
        feature("hover", value.rawValue)
    }

    public static func anyHover(_ value: HoverCapability) -> W3C.CSS.Media {
        feature("any-hover", value.rawValue)
    }

    public static func pointer(_ value: PointerCapability) -> W3C.CSS.Media {
        feature("pointer", value.rawValue)
    }

    public static func anyPointer(_ value: PointerCapability) -> W3C.CSS.Media {
        feature("any-pointer", value.rawValue)
    }

    public static func displayMode(_ value: DisplayMode) -> W3C.CSS.Media {
        feature("display-mode", value.rawValue)
    }

    public static func resolution(_ value: W3C.CSS.Resolution) -> W3C.CSS.Media {
        feature("resolution", value)
    }

    public static func minResolution(_ value: W3C.CSS.Resolution) -> W3C.CSS.Media {
        feature("min-resolution", value)
    }

    public static func maxResolution(_ value: W3C.CSS.Resolution) -> W3C.CSS.Media {
        feature("max-resolution", value)
    }

    public static func scripting(_ value: ScriptingState) -> W3C.CSS.Media {
        feature("scripting", value.rawValue)
    }

    public static func update(_ value: UpdateFrequency) -> W3C.CSS.Media {
        feature("update", value.rawValue)
    }
}

extension W3C.CSS.Media {

    public static func && (lhs: W3C.CSS.Media, rhs: W3C.CSS.Media?) -> W3C.CSS.Media {
        lhs.and(rhs)
    }

    public static func || (lhs: W3C.CSS.Media, rhs: W3C.CSS.Media?) -> W3C.CSS.Media {
        lhs.or(rhs)
    }

    public static prefix func ! (query: W3C.CSS.Media) -> W3C.CSS.Media {
        query.not()
    }
}
