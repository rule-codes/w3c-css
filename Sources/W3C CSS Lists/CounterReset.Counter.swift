public import W3C_CSS

extension W3C.CSS.CounterReset {
    @frozen public struct Counter: Sendable, Hashable {

        public let name: W3C.CSSOM.CustomIdent

        public let reversed: Bool

        public let value: Int?

        public init(name: W3C.CSSOM.CustomIdent, reversed: Bool = false, value: (some BinaryInteger)? = Int?.none) {
            self.name = name
            self.reversed = reversed
            self.value = value.map { value in Int(clamping: value) }
        }
    }
}
