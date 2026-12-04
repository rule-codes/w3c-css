public import W3C_CSS_Shared

extension W3C.CSS.TextIndent {
    /// The keywords that may follow the indentation: `hanging` inverts which lines are indented, and
    /// `each-line` also indents each line after a forced line break.
    public struct Keywords: OptionSet, Sendable, Hashable {
        public let rawValue: UInt8

        public init(rawValue: UInt8) {
            self.rawValue = rawValue
        }
    }
}

extension W3C.CSS.TextIndent.Keywords {

    public static let hanging = Keywords(rawValue: 1 << 0)

    public static let eachLine = Keywords(rawValue: 1 << 1)
}
