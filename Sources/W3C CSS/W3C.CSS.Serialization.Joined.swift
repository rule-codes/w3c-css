extension W3C.CSS.Serialization {

    /// The text of `values`, with `separator` between each two, written into one string and no array.
    @inlinable
    public static func joined<Values: Swift.Sequence>(
        _ values: Values,
        separator: String,
        _ text: (Values.Element) -> String
    ) -> String {
        var result = ""
        var first = true
        for value in values {
            if !first { result += separator }
            first = false
            result += text(value)
        }
        return result
    }

    /// The descriptions of `values`, with `separator` between each two, written into one string and no array.
    @inlinable
    public static func joined<Values: Swift.Sequence>(
        _ values: Values,
        separator: String
    ) -> String where Values.Element: CustomStringConvertible {
        joined(values, separator: separator) { value in value.description }
    }
}
