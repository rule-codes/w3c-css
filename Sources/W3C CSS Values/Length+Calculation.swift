public import W3C_CSS

extension W3C.CSS.Length {
    public static func percent(_ value: Double) -> W3C.CSS.Length {
        .calculation(.percentage(W3C.CSS.Percentage(value)))
    }
}
