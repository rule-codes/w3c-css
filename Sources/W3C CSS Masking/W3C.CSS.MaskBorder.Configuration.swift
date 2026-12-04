public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.MaskBorder {
    public struct Configuration: Sendable, Hashable, CustomStringConvertible {

        public let source: Source

        public let slice: Slice

        public let width: Width?

        public let outset: Outset?

        public let `repeat`: Repeat?

        public let mode: Mode?

        public init(
            source: Source,
            slice: Slice,
            width: Width? = nil,
            outset: Outset? = nil,
            repeat: Repeat? = nil,
            mode: Mode? = nil
        ) {
            self.source = source
            self.slice = slice
            self.width = width
            self.outset = outset
            self.repeat = `repeat`
            self.mode = mode
        }
    }
}
