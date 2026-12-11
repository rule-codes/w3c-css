public import W3C_CSS

extension W3C.CSS.TextIndent {
    @frozen public struct Keywords: OptionSet, Sendable, Hashable {
        public let rawValue: UInt8

        public init(rawValue: UInt8) {
            self.rawValue = rawValue
        }
    }
}

extension W3C.CSS.TextIndent.Keywords {

    public static let hanging = Self(rawValue: 1 << 0)

    public static let eachLine = Self(rawValue: 1 << 1)
}
