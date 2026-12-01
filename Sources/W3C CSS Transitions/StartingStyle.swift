public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

/// The `@starting-style` rule (CSS Transitions Level 2, section 3). At the top level it holds rules, given
/// with `W3C.CSS.Rule.At(_:_:)`; nested in a style rule it holds declarations, set here in order.
public struct StartingStyle: DescriptorRule {
    public var descriptors: [Declaration] = []

    public init() {}
}

extension StartingStyle {
    public static let identifier: String = "starting-style"

    public var prelude: String { "" }

    public static func standalone() -> StartingStyle {
        StartingStyle()
    }

    public static func nested() -> StartingStyle {
        StartingStyle()
    }

    public func declaration(_ property: String, _ value: String) -> StartingStyle {
        setting(property, value)
    }

    public func opacity(_ value: Double) -> StartingStyle {
        declaration("opacity", value.formatted(Formatter.Number()))
    }

    public func transform(_ value: String) -> StartingStyle {
        declaration("transform", value)
    }

    public func scale(_ x: Double, _ y: Double) -> StartingStyle {
        transform("scale(\(x.formatted(Formatter.Number())), \(y.formatted(Formatter.Number())))")
    }

    public func scaleX(_ value: Double) -> StartingStyle {
        transform("scaleX(\(value.formatted(Formatter.Number())))")
    }

    public func scaleY(_ value: Double) -> StartingStyle {
        transform("scaleY(\(value.formatted(Formatter.Number())))")
    }

    public func backgroundColor(_ value: W3C_CSS_Values::Color) -> StartingStyle {
        declaration("background-color", value.description)
    }
}
