import ASCII
public import W3C
public import W3C_CSS

extension W3C.CSS {
    public struct HexColor: Sendable, Hashable {

        public let value: String

        public init(_ value: String) {
            if value.hasPrefix("#") {
                self.value = value
            } else {
                self.value = "#" + value
            }
        }

    }
}

extension W3C.CSS.HexColor {

    public static func rgb(_ red: some BinaryInteger, _ green: some BinaryInteger, _ blue: some BinaryInteger) -> W3C.CSS.HexColor {
        var text = "#"
        append(UInt8(clamping: red), to: &text)
        append(UInt8(clamping: green), to: &text)
        append(UInt8(clamping: blue), to: &text)
        return W3C.CSS.HexColor(text)
    }

    public static func rgba(_ red: some BinaryInteger, _ green: some BinaryInteger, _ blue: some BinaryInteger, _ alpha: Double) -> W3C.CSS.HexColor {
        var text = "#"
        append(UInt8(clamping: red), to: &text)
        append(UInt8(clamping: green), to: &text)
        append(UInt8(clamping: blue), to: &text)
        append(UInt8((Swift.min(Swift.max(0.0, alpha), 1.0) * 255).rounded()), to: &text)
        return W3C.CSS.HexColor(text)
    }

    /// Appends the two upper-case hexadecimal digits of `byte`.
    private static func append(_ byte: UInt8, to text: inout String) {
        if let high = ASCII.Hexadecimal.code(byte >> 4) { text.unicodeScalars.append(Unicode.Scalar(high.underlying)) }
        if let low = ASCII.Hexadecimal.code(byte & 0x0F) { text.unicodeScalars.append(Unicode.Scalar(low.underlying)) }
    }

    public var isValid: Bool {
        guard value.hasPrefix("#") else { return false }
        let hex = value.dropFirst()

        guard [3, 4, 6, 8].contains(hex.count) else { return false }

        return hex.allSatisfy { char in
            (char >= "0" && char <= "9") || (char >= "A" && char <= "F")
                || (char >= "a" && char <= "f")
        }
    }
}

extension W3C.CSS.HexColor: CustomStringConvertible {

    public var description: String {
        return value
    }
}
