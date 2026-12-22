public import W3C_CSS

extension W3C.CSS {
    public protocol CalculationConvertible {
        static func calc(_ calculation: W3C.CSS.Calculation) -> Self
    }
}

extension W3C.CSS.CalculationConvertible {
    public static func min(_ first: W3C.CSS.Calculation, _ rest: W3C.CSS.Calculation...) -> Self {
        .calc(.minimum(CollectionOfOne(first) + rest))
    }

    public static func max(_ first: W3C.CSS.Calculation, _ rest: W3C.CSS.Calculation...) -> Self {
        .calc(.maximum(CollectionOfOne(first) + rest))
    }

    public static func clamp(
        _ minimum: W3C.CSS.Calculation,
        _ preferred: W3C.CSS.Calculation,
        _ maximum: W3C.CSS.Calculation
    ) -> Self {
        .calc(.clamp(minimum: minimum, preferred: preferred, maximum: maximum))
    }

    public static func environment(_ variable: W3C.CSS.Environment, or fallback: W3C.CSS.Calculation? = nil) -> Self {
        .calc(.environment(variable, fallback: fallback))
    }
}
