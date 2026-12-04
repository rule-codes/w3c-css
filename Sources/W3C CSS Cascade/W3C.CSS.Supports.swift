public import W3C_CSS_Selectors
public import W3C_CSS_Shared
public import W3C_CSS_Syntax

extension W3C.CSS {
    /// A supports condition (CSS Conditional Rules Level 3, section 6), the prelude of `@supports`. It is kept
    /// as a value: `and`, `or` and `not` nest as they are meant and are written with the parentheses CSS needs.
    public struct Supports: AtRule, CustomStringConvertible {
        public var condition: Condition

        public init(_ condition: Condition) {
            self.condition = condition
        }
    }
}

extension W3C.CSS.Supports {
    public indirect enum Condition: Sendable, Hashable {
        case declaration(W3C.CSS.Declaration)
        case selector(W3C.CSS.Selector)
        case fontTech(FontTechnology)
        case fontFormat(FontFormat)
        case not(Condition)
        case and([Condition])
        case or([Condition])
    }
}

extension W3C.CSS.Supports.Condition: CustomStringConvertible {
    public var description: String {
        switch self {
        case .declaration(let declaration):
            "(\(declaration.name.text): \(declaration.value)\(declaration.isImportant ? " !important" : ""))"

        case .selector(let selector): "selector(\(selector))"
        case .fontTech(let technology): "font-tech(\(technology.rawValue))"
        case .fontFormat(let format): "font-format(\(format.rawValue))"
        case .not(let condition): "not " + condition.inParens
        case .and(let conditions): conditions.map(\.inParens).joined(separator: " and ")
        case .or(let conditions): conditions.map(\.inParens).joined(separator: " or ")
        }
    }

    /// The condition where a `<supports-in-parens>` goes: a feature as it is, anything else in parentheses.
    var inParens: String {
        switch self {
        case .declaration, .selector, .fontTech, .fontFormat: description
        case .and(let conditions) where conditions.count == 1: conditions[0].inParens
        case .or(let conditions) where conditions.count == 1: conditions[0].inParens
        default: "(" + description + ")"
        }
    }
}

extension W3C.CSS.Supports {
    public static let identifier: String = "supports"

    public var prelude: String { condition.description }

    public var description: String { prelude }

    public static func property(_ property: String, _ value: String) -> W3C.CSS.Supports {
        W3C.CSS.Supports(.declaration(W3C.CSS.Declaration(name: .init(property), value: value)))
    }

    /// The condition that the browser supports a typed declaration.
    public static func declares<Declared: W3C.CSS.Property>(_ value: Declared) -> W3C.CSS.Supports {
        property(Declared.property, value.description)
    }

    public static func selector(_ selector: W3C.CSS.Selector) -> W3C.CSS.Supports {
        W3C.CSS.Supports(.selector(selector))
    }

    public static func fontTech(_ technology: FontTechnology) -> W3C.CSS.Supports {
        W3C.CSS.Supports(.fontTech(technology))
    }

    public static func fontFormat(_ format: FontFormat) -> W3C.CSS.Supports {
        W3C.CSS.Supports(.fontFormat(format))
    }

    public static func not(_ condition: W3C.CSS.Supports) -> W3C.CSS.Supports {
        W3C.CSS.Supports(.not(condition.condition))
    }

    public func and(_ other: W3C.CSS.Supports) -> W3C.CSS.Supports {
        let left: [Condition] = if case .and(let conditions) = condition { conditions } else { [condition] }
        let right: [Condition] = if case .and(let conditions) = other.condition { conditions } else { [other.condition] }
        return W3C.CSS.Supports(.and(left + right))
    }

    public func or(_ other: W3C.CSS.Supports) -> W3C.CSS.Supports {
        let left: [Condition] = if case .or(let conditions) = condition { conditions } else { [condition] }
        let right: [Condition] = if case .or(let conditions) = other.condition { conditions } else { [other.condition] }
        return W3C.CSS.Supports(.or(left + right))
    }
}

extension W3C.CSS.Import {
    /// The import with a supports condition it holds under.
    public func supports(_ condition: W3C.CSS.Supports) -> W3C.CSS.Import {
        var copy = self
        copy.supportsCondition = condition.prelude
        return copy
    }
}

extension W3C.CSS.Supports {

    public enum FontTechnology: String, Hashable, Sendable {

        case colorCOLRv0 = "color-COLRv0"
        case colorCOLRv1 = "color-COLRv1"
        case colorSVG = "color-svg"
        case colorSBIX = "color-sbix"
        case colorCBDT = "color-cbdt"

        case featuresOpenType = "features-opentype"
        case featuresAAT = "features-aat"
        case featuresGraphite = "features-graphite"

        case incrementalPatch = "incremental-patch"
        case incrementalRange = "incremental-range"
        case incrementalAuto = "incremental-auto"

        case variations = "variations"
        case palettes = "palettes"
    }

    public enum FontFormat: String, Hashable, Sendable {
        case collection = "collection"
        case embeddedOpenType = "embedded-opentype"
        case opentype = "opentype"
        case svg = "svg"
        case truetype = "truetype"
        case woff = "woff"
        case woff2 = "woff2"
    }
}
