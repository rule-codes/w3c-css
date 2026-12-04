public import W3C_CSS_Images
import W3C_CSS_Positioning
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Mask {
    public struct Configuration: Sendable, Hashable, CustomStringConvertible {

        public let reference: MaskReference

        public let position: Position?

        public let size: Size?

        public let `repeat`: RepeatStyle?

        public let clip: GeometryBox?

        public let origin: GeometryBox?

        public let composite: Composite?

        public let mode: MaskingMode?

        public init(
            _ reference: MaskReference,
            position: Position? = nil,
            size: Size? = nil,
            repeat: RepeatStyle? = nil,
            clip: GeometryBox? = nil,
            origin: GeometryBox? = nil,
            composite: Composite? = nil,
            mode: MaskingMode? = nil
        ) {
            self.reference = reference
            self.position = position
            self.size = size
            self.repeat = `repeat`
            self.clip = clip
            self.origin = origin
            self.composite = composite
            self.mode = mode
        }
    }
}
