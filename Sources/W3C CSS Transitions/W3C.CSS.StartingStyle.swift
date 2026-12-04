public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS {
    /// The `@starting-style` rule (CSS Transitions Level 2, section 3). At the top level it holds rules, given
    /// with `W3C.CSS.Rule.At(_:_:)`; nested in a style rule it holds declarations, set here in order.
    public struct StartingStyle: DescriptorRule {
        public var descriptors: [Declaration] = []

        public init() {}
    }
}

extension W3C.CSS.StartingStyle {
    public static let identifier: String = "starting-style"

    public var prelude: String { "" }

    public static func standalone() -> W3C.CSS.StartingStyle {
        W3C.CSS.StartingStyle()
    }

    public static func nested() -> W3C.CSS.StartingStyle {
        W3C.CSS.StartingStyle()
    }

    public func declaration(_ property: String, _ value: String) -> W3C.CSS.StartingStyle {
        setting(property, value)
    }

    public func opacity(_ value: Double) -> W3C.CSS.StartingStyle {
        declaration("opacity", value.formatted(Formatter.Number()))
    }

    public func transform(_ value: String) -> W3C.CSS.StartingStyle {
        declaration("transform", value)
    }

    public func scale(_ x: Double, _ y: Double) -> W3C.CSS.StartingStyle {
        transform("scale(\(x.formatted(Formatter.Number())), \(y.formatted(Formatter.Number())))")
    }

    public func scaleX(_ value: Double) -> W3C.CSS.StartingStyle {
        transform("scaleX(\(value.formatted(Formatter.Number())))")
    }

    public func scaleY(_ value: Double) -> W3C.CSS.StartingStyle {
        transform("scaleY(\(value.formatted(Formatter.Number())))")
    }

    public func backgroundColor(_ value: W3C.CSS.Color) -> W3C.CSS.StartingStyle {
        declaration("background-color", value.description)
    }
}
