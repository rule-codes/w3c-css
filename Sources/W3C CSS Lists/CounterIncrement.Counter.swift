public import W3C_CSS

extension W3C.CSS.CounterIncrement {
    @frozen public struct Counter: Sendable, Hashable {

        public let name: W3C.CSSOM.CustomIdent

        public let value: Int?

        public init(name: W3C.CSSOM.CustomIdent, value: (some BinaryInteger)? = Int?.none) {
            self.name = name
            self.value = value.map { value in Int(clamping: value) }
        }
    }
}
