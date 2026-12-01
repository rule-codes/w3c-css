public import W3C_CSS_Shared

extension Length {
    /// A percentage as a term of a length calculation.
    public static func percent(_ value: Double) -> Length {
        .calculation(.percentage(Percentage(value)))
    }
}
