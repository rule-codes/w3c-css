public import W3C_CSS_Shared

extension W3C.CSS {
    /// The `@charset` rule (CSS Syntax Level 3, section 8.2): the encoding, as a string.
    public struct CharSet: AtRule, CustomStringConvertible {
        public var encoding: String

        public init(_ encoding: String) {
            self.encoding = encoding
        }
    }
}

extension W3C.CSS.CharSet {
    public static let identifier: String = "charset"

    public var prelude: String { W3C.CSSOM.String(encoding).description }

    public var rule: W3C.CSS.Rule { .at(.init(Self.identifier, prelude)) }

    public var description: String { rule.description }

    public static let utf8 = W3C.CSS.CharSet("UTF-8")

    public static let utf16 = W3C.CSS.CharSet("UTF-16")

    public static let latin1 = W3C.CSS.CharSet("ISO-8859-1")

    public static let latin9 = W3C.CSS.CharSet("ISO-8859-15")

    public static let windows1252 = W3C.CSS.CharSet("windows-1252")
}
