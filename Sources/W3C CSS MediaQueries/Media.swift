public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

/// A media query list (Media Queries Level 4, section 2), the prelude of `@media`. It holds where any one
/// of its queries holds. Queries and conditions are kept as values and serialized by CSSOM's rules.
public struct Media: AtRule, CustomStringConvertible {
    public var queries: [Query]

    public init(_ queries: [Query]) {
        self.queries = queries
    }

    public init(_ type: MediaType) {
        self.init([.type(type)])
    }
}

extension Media {
    /// One media query: a media type, perhaps negated or marked `only`, with a condition; or a condition alone.
    public enum Query: Sendable, Hashable {
        case type(MediaType, Modifier? = nil, Condition? = nil)
        case condition(Condition)
    }

    public enum Modifier: String, Sendable, Hashable {
        case not
        case only
    }

    /// A media condition: features joined by `and`, `or` and `not`, nested as they are meant.
    public indirect enum Condition: Sendable, Hashable {
        case feature(String, String? = nil)
        case not(Condition)
        case and([Condition])
        case or([Condition])
    }
}

extension Media.Condition: CustomStringConvertible {
    public var description: String {
        switch self {
        case .feature(let name, nil): "(\(name))"
        case .feature(let name, let value?): "(\(name): \(value))"
        case .not(let condition): "not " + condition.inParens
        case .and(let conditions): conditions.map(\.inParens).joined(separator: " and ")
        case .or(let conditions): conditions.map(\.inParens).joined(separator: " or ")
        }
    }

    /// The condition where a `<media-in-parens>` goes: a feature as it is, anything else in parentheses.
    var inParens: String {
        switch self {
        case .feature: description
        case .and(let conditions) where conditions.count == 1: conditions[0].inParens
        case .or(let conditions) where conditions.count == 1: conditions[0].inParens
        default: "(" + description + ")"
        }
    }

    /// The condition after a media type's `and`, where `or` and `not` must be in parentheses.
    var withoutOr: String {
        switch self {
        case .and: description
        default: inParens
        }
    }

    func and(_ other: Self) -> Self {
        let left: [Self] = if case .and(let conditions) = self { conditions } else { [self] }
        let right: [Self] = if case .and(let conditions) = other { conditions } else { [other] }
        return .and(left + right)
    }

    func or(_ other: Self) -> Self {
        let left: [Self] = if case .or(let conditions) = self { conditions } else { [self] }
        let right: [Self] = if case .or(let conditions) = other { conditions } else { [other] }
        return .or(left + right)
    }
}

extension Media.Query: CustomStringConvertible {
    /// The query as CSSOM serializes it (CSSOM, section 4.2): `all and` is left out before a condition.
    public var description: String {
        switch self {
        case .condition(let condition):
            return condition.description

        case .type(.all, nil, let condition?):
            return condition.description

        case .type(let type, let modifier, let condition):
            let head = (modifier.map { $0.rawValue + " " } ?? "") + type.rawValue
            return head + (condition.map { " and " + $0.withoutOr } ?? "")
        }
    }

    /// Both queries at once. A negated media type joined with more cannot be one query; such a join keeps
    /// the left query's type and negation.
    func and(_ other: Self) -> Self {
        func joined(_ lhs: Media.Condition?, _ rhs: Media.Condition?) -> Media.Condition? {
            switch (lhs, rhs) {
            case (nil, let condition), (let condition, nil): condition
            case (let lhs?, let rhs?): lhs.and(rhs)
            }
        }
        switch (self, other) {
        case (.condition(let lhs), .condition(let rhs)):
            return .condition(lhs.and(rhs))

        case (.type(let type, let modifier, let lhs), .condition(let rhs)),
            (.condition(let rhs), .type(let type, let modifier, let lhs)):
            return .type(type, modifier, joined(lhs, rhs))

        case (.type(let type, .not, let lhs), .type(let otherType, .not, let rhs)) where type == otherType:
            // not (t and a) and not (t and b) is not (t and (a or b)).
            guard let lhs, let rhs else { return .type(type, .not) }
            return .type(type, .not, .or([lhs, rhs]))

        case (.type(let type, let modifier, let lhs), .type(_, let otherModifier, let rhs)):
            return .type(type, modifier ?? otherModifier, joined(lhs, rhs))
        }
    }

    var negated: Self {
        switch self {
        case .condition(let condition): .condition(.not(condition))
        case .type(let type, .not, let condition): .type(type, nil, condition)
        case .type(let type, _, let condition): .type(type, .not, condition)
        }
    }
}

extension Media {
    public static let identifier: String = "media"

    /// The query list as CSSOM serializes it: queries separated by a comma and a space.
    public var prelude: String { queries.map(\.description).joined(separator: ", ") }

    public var description: String { prelude }

    /// The rule's head: `@media` and the query list.
    public var rawValue: String { "@" + Self.identifier + " " + prelude }

    private static func feature<Value: CustomStringConvertible>(_ name: String, _ value: Value) -> Media {
        Media([.condition(.feature(name, value.description))])
    }

    /// Where both hold: every query of one joined with every query of the other.
    public func and(_ other: Media?) -> Media {
        guard let other else { return self }
        return Media(queries.flatMap { query in other.queries.map { query.and($0) } })
    }

    /// Where it does not hold: by De Morgan, where none of its queries holds.
    public func not() -> Media {
        queries.map { Media([$0.negated]) }.reduce(nil) { $0?.and($1) ?? $1 } ?? self
    }

    public func only() -> Media {
        Media(
            queries.map { query in
                guard case .type(let type, nil, let condition) = query else { return query }
                return .type(type, .only, condition)
            }
        )
    }

    /// Where either holds: the two query lists as one.
    public func or(_ other: Media?) -> Media {
        guard let other else { return self }
        return Media(queries + other.queries)
    }

    public static let all = Media(.all)
    public static let print = Media(.print)
    public static let screen = Media(.screen)

    public static let dark = prefersColorScheme(.dark)

    public static let desktop = Media([.type(.screen, .only, .feature("min-width", "832px"))])

    public static let mobile = Media([.type(.screen, .only, .feature("max-width", "831px"))])

    public static let tablet = Media([
        .type(.screen, .only, .and([.feature("min-width", "768px"), .feature("max-width", "1024px")]))
    ])

    public static let landscape = orientation(.landscape)

    public static let portrait = orientation(.portrait)

    /// Two device pixels to a CSS pixel or more (Media Queries Level 4, section 5.3).
    public static let retina = minResolution(.dppx(2))

    public static let smallMobile = Media([.type(.screen, .only, .feature("max-width", "320px"))])

    public static let largeMobile = Media([
        .type(.screen, .only, .and([.feature("min-width", "321px"), .feature("max-width", "767px")]))
    ])

    public static let largeDesktop = Media([.type(.screen, .only, .feature("min-width", "1200px"))])

    public static let hover = feature("hover", "hover")

    public static let reducedMotion = prefersReducedMotion(.reduce)
}

extension Media {

    public enum MediaType: String, Hashable, Sendable {

        case all

        case print

        case screen
    }
}

extension Media {

    public static func width(_ value: LengthPercentage) -> Media {
        feature("width", value)
    }

    public static func minWidth(_ value: LengthPercentage) -> Media {
        feature("min-width", value)
    }

    public static func maxWidth(_ value: LengthPercentage) -> Media {
        feature("max-width", value)
    }

    public static func height(_ value: LengthPercentage) -> Media {
        feature("height", value)
    }

    public static func minHeight(_ value: LengthPercentage) -> Media {
        feature("min-height", value)
    }

    public static func maxHeight(_ value: LengthPercentage) -> Media {
        feature("max-height", value)
    }

    public static func aspectRatio(_ width: Int, _ height: Int) -> Media {
        feature("aspect-ratio", "\(width) / \(height)")
    }

    public static func minAspectRatio(_ width: Int, _ height: Int) -> Media {
        feature("min-aspect-ratio", "\(width) / \(height)")
    }

    public static func maxAspectRatio(_ width: Int, _ height: Int) -> Media {
        feature("max-aspect-ratio", "\(width) / \(height)")
    }

    public static func orientation(_ value: Orientation) -> Media {
        feature("orientation", value.rawValue)
    }

    public static func prefersColorScheme(_ value: ColorScheme) -> Media {
        feature("prefers-color-scheme", value.rawValue)
    }

    public static func prefersReducedMotion(_ value: ReducedMotion = .reduce) -> Media {
        feature("prefers-reduced-motion", value.rawValue)
    }

    public static func prefersContrast(_ value: Contrast) -> Media {
        feature("prefers-contrast", value.rawValue)
    }

    public static func prefersReducedTransparency(_ value: ReducedTransparency = .reduce) -> Media {
        feature("prefers-reduced-transparency", value.rawValue)
    }

    public static func forcedColors(_ value: ForcedColors = .active) -> Media {
        feature("forced-colors", value.rawValue)
    }

    public static func prefersReducedData(_ value: ReducedData = .reduce) -> Media {
        feature("prefers-reduced-data", value.rawValue)
    }

    public static func hover(_ value: HoverCapability) -> Media {
        feature("hover", value.rawValue)
    }

    public static func anyHover(_ value: HoverCapability) -> Media {
        feature("any-hover", value.rawValue)
    }

    public static func pointer(_ value: PointerCapability) -> Media {
        feature("pointer", value.rawValue)
    }

    public static func anyPointer(_ value: PointerCapability) -> Media {
        feature("any-pointer", value.rawValue)
    }

    public static func displayMode(_ value: DisplayMode) -> Media {
        feature("display-mode", value.rawValue)
    }

    public static func resolution(_ value: Resolution) -> Media {
        feature("resolution", value)
    }

    public static func minResolution(_ value: Resolution) -> Media {
        feature("min-resolution", value)
    }

    public static func maxResolution(_ value: Resolution) -> Media {
        feature("max-resolution", value)
    }

    public static func scripting(_ value: ScriptingState) -> Media {
        feature("scripting", value.rawValue)
    }

    public static func update(_ value: UpdateFrequency) -> Media {
        feature("update", value.rawValue)
    }
}

extension Media {

    public enum Orientation: String, Hashable, Sendable {
        case portrait
        case landscape
    }

    public enum ColorScheme: String, Hashable, Sendable {
        case light
        case dark
    }

    public enum ReducedMotion: String, Hashable, Sendable {
        case reduce
        case noPreference = "no-preference"
    }

    public enum ReducedTransparency: String, Hashable, Sendable {
        case reduce
        case noPreference = "no-preference"
    }

    public enum ForcedColors: String, Hashable, Sendable {
        case active
        case none
    }

    public enum Contrast: String, Hashable, Sendable {
        case more
        case less
        case custom
        case noPreference = "no-preference"
    }

    public enum ReducedData: String, Hashable, Sendable {
        case reduce
        case noPreference = "no-preference"
    }

    public enum HoverCapability: String, Hashable, Sendable {
        case hover
        case none
    }

    public enum PointerCapability: String, Hashable, Sendable {
        case none
        case coarse
        case fine
    }

    public enum DisplayMode: String, Hashable, Sendable {
        case fullscreen
        case standalone
        case minimalUi = "minimal-ui"
        case browser
        case pictureInPicture = "picture-in-picture"
    }

    public enum ScriptingState: String, Hashable, Sendable {
        case enabled
        case initialOnly = "initial-only"
        case none
    }

    public enum UpdateFrequency: String, Hashable, Sendable {
        case none
        case slow
        case fast
    }
}

extension Media {

    public static func && (lhs: Media, rhs: Media?) -> Media {
        lhs.and(rhs)
    }

    public static func || (lhs: Media, rhs: Media?) -> Media {
        lhs.or(rhs)
    }

    public static prefix func ! (query: Media) -> Media {
        query.not()
    }
}
