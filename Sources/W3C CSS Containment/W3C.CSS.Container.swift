public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS {
    /// The prelude of `@container` (CSS Conditional Rules Level 5, section 6): an optional container name and
    /// a container query, kept as a value and written with the parentheses CSS needs.
    public struct Container: AtRule, CustomStringConvertible {
        public var name: String?
        public var condition: Condition

        public init(_ name: String? = nil, _ condition: Condition) {
            self.name = name
            self.condition = condition
        }
    }
}

extension W3C.CSS.Container {
    public static let identifier: String = "container"

    public var prelude: String {
        (name.map { W3C.CSSOM.Ident($0).description + " " } ?? "") + condition.description
    }

    public var description: String { prelude }

    public static func width(name: String? = nil, _ comparison: SizeComparison) -> W3C.CSS.Container {
        W3C.CSS.Container(name, .width(comparison))
    }

    public static func height(name: String? = nil, _ comparison: SizeComparison) -> W3C.CSS.Container {
        W3C.CSS.Container(name, .height(comparison))
    }

    public static func inlineSize(name: String? = nil, _ comparison: SizeComparison) -> W3C.CSS.Container {
        W3C.CSS.Container(name, .inlineSize(comparison))
    }

    public static func blockSize(name: String? = nil, _ comparison: SizeComparison) -> W3C.CSS.Container {
        W3C.CSS.Container(name, .blockSize(comparison))
    }

    public static func aspectRatio(name: String? = nil, _ comparison: RatioComparison) -> W3C.CSS.Container {
        W3C.CSS.Container(name, .aspectRatio(comparison))
    }

    public static func orientation(name: String? = nil, _ orientation: Orientation) -> W3C.CSS.Container {
        W3C.CSS.Container(name, .orientation(orientation))
    }

    public static func scrollState(name: String? = nil, _ state: ScrollState) -> W3C.CSS.Container {
        W3C.CSS.Container(name, .scrollState(state))
    }

    public static func style(name: String? = nil, _ declaration: W3C.CSS.Declaration) -> W3C.CSS.Container {
        W3C.CSS.Container(name, .style(declaration))
    }

    public static func not(name: String? = nil, _ condition: Condition) -> W3C.CSS.Container {
        W3C.CSS.Container(name, .not(condition))
    }

    public func and(_ condition: Condition) -> W3C.CSS.Container {
        W3C.CSS.Container(name, self.condition.and(condition))
    }

    public func or(_ condition: Condition) -> W3C.CSS.Container {
        W3C.CSS.Container(name, self.condition.or(condition))
    }

    /// Both queries, under the left-hand container's name.
    public static func && (lhs: W3C.CSS.Container, rhs: W3C.CSS.Container) -> W3C.CSS.Container {
        lhs.and(rhs.condition)
    }

    /// Either query, under the left-hand container's name.
    public static func || (lhs: W3C.CSS.Container, rhs: W3C.CSS.Container) -> W3C.CSS.Container {
        lhs.or(rhs.condition)
    }
}
