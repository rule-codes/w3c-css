extension W3C.CSS.Serialization {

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

    @inlinable
    public static func joined<Values: Swift.Sequence>(
        _ values: Values,
        separator: String
    ) -> String where Values.Element: CustomStringConvertible {
        joined(values, separator: separator) { value in value.description }
    }

    @inlinable
    public static func append(_ word: String, after separator: String = " ", to text: inout String) {
        if !text.isEmpty { text += separator }
        text += word
    }

    @inlinable
    public static func function(_ name: String, _ arguments: String) -> String {
        var text = ""
        text.reserveCapacity(name.utf8.count + arguments.utf8.count + 2)
        text += name
        text += "("
        text += arguments
        text += ")"
        return text
    }

    @inlinable
    public static func function(_ name: String, _ write: (inout String) -> Void) -> String {
        var text = ""
        text.reserveCapacity(64)
        text += name
        text += "("
        write(&text)
        text += ")"
        return text
    }
}
