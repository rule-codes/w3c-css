public import W3C_CSS_Shared

extension W3C.CSS.CounterIncrement {
    public struct Counter: Sendable, Hashable {

        public let name: W3C.CSSOM.CustomIdent

        public let value: Int?

        public init(name: W3C.CSSOM.CustomIdent, value: (some BinaryInteger)? = Int?.none) {
            self.name = name
            self.value = value.map { value in Int(value) }
        }
    }
}

extension W3C.CSS.CounterIncrement.Counter {
    @available(*, deprecated, message: "leave value out for no value, or pass the value itself")
    @_disfavoredOverload
    public init(name: W3C.CSSOM.CustomIdent, value: Int?) {
        self.init(name: name, value: value.map { value in value })
    }
}
