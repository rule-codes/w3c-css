public import W3C_CSS_Shared

extension W3C.CSS.Length {
    /// A percentage as a term of a length calculation.
    public static func percent(_ value: Double) -> W3C.CSS.Length {
        .calculation(.percentage(W3C.CSS.Percentage(value)))
    }
}
