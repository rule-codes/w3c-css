public import W3C_CSS_Shared

extension W3C.CSS.CounterReset {
    public struct Counter: Sendable, Hashable {

        public let name: W3C.CSSOM.CustomIdent

        public let reversed: Bool

        public let value: Int?

        public init(name: W3C.CSSOM.CustomIdent, reversed: Bool = false, value: (some BinaryInteger)? = Int?.none) {
            self.name = name
            self.reversed = reversed
            self.value = value.map { value in Int(value) }
        }
    }
}

extension W3C.CSS.CounterReset.Counter {
    @available(*, deprecated, message: "rewrite: init(name: $0)")
    @_disfavoredOverload
    public init(name: W3C.CSSOM.CustomIdent, value: Int?) {
        self.init(name: name, value: value)
    }

    @available(*, deprecated, message: "rewrite: init(name: $0, reversed: $1)")
    @_disfavoredOverload
    public init(name: W3C.CSSOM.CustomIdent, reversed: Bool, value: Int?) {
        self.init(name: name, reversed: reversed, value: value)
    }
}
