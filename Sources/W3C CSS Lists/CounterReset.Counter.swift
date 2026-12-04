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
    @available(*, deprecated, message: "leave value out for no value, or pass the value itself")
    @_disfavoredOverload
    public init(name: W3C.CSSOM.CustomIdent, reversed: Bool, value: Int?) {
        self.init(name: name, reversed: reversed, value: value.map { value in value })
    }
}
