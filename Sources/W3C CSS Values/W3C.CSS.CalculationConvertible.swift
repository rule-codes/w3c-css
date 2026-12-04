public import W3C_CSS_Shared

extension W3C.CSS {
    /// A value a math function can stand in place of (CSS Values and Units Level 4, section 10).
    ///
    /// The numeric types conform, and so does every type made from one, so a calculation is written
    /// the same way wherever the specification allows one.
    public protocol CalculationConvertible {
        /// The math function `calculation` in place of the value: `calc()`, or the function itself where it needs no `calc()` around it.
        static func calc(_ calculation: W3C.CSS.Calculation) -> Self
    }
}

extension W3C.CSS.CalculationConvertible {
    /// The smallest of the given values: `min()`.
    public static func min(_ first: W3C.CSS.Calculation, _ rest: W3C.CSS.Calculation...) -> Self {
        .calc(.minimum([first] + rest))
    }

    /// The largest of the given values: `max()`.
    public static func max(_ first: W3C.CSS.Calculation, _ rest: W3C.CSS.Calculation...) -> Self {
        .calc(.maximum([first] + rest))
    }

    /// The preferred value held between a minimum and a maximum: `clamp()`.
    public static func clamp(
        _ minimum: W3C.CSS.Calculation,
        _ preferred: W3C.CSS.Calculation,
        _ maximum: W3C.CSS.Calculation
    ) -> Self {
        .calc(.clamp(minimum: minimum, preferred: preferred, maximum: maximum))
    }

    /// An environment variable, with the value to use where the user agent does not define it: `env()`.
    public static func environment(_ variable: W3C.CSS.Environment, or fallback: W3C.CSS.Calculation? = nil) -> Self {
        .calc(.environment(variable, fallback: fallback))
    }
}
