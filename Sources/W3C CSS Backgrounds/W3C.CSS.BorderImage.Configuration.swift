public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.BorderImage {
    public struct Configuration: Sendable, Hashable, CustomStringConvertible {

        public let source: Source

        public let slice: Slice

        public let width: Width?

        public let outset: Outset?

        public let `repeat`: Repeat?

        public init(
            source: Source,
            slice: Slice,
            width: Width? = nil,
            outset: Outset? = nil,
            repeat: Repeat? = nil
        ) {
            self.source = source
            self.slice = slice
            self.width = width
            self.outset = outset
            self.repeat = `repeat`
        }
    }
}
