public import W3C_CSS
import W3C_CSS_Color
public import W3C_CSS_Images
public import W3C_CSS_Values

extension W3C.CSS.Background {
    // UNFROZEN: a record of parts; later CSS levels add parts
    public struct Layer: Sendable, Hashable {

        public var image: W3C.CSS.Image?

        public var position: W3C.CSS.BackgroundPosition?

        public var size: W3C.CSS.BackgroundSize?

        public var `repeat`: W3C.CSS.BackgroundRepeat?

        public var attachment: W3C.CSS.BackgroundAttachment?

        public var origin: W3C.CSS.BackgroundOrigin?

        public var clip: W3C.CSS.BackgroundClip?

        public var color: W3C.CSS.Color?

        public init(
            image: W3C.CSS.Image? = nil,
            position: W3C.CSS.BackgroundPosition? = nil,
            size: W3C.CSS.BackgroundSize? = nil,
            repeat: W3C.CSS.BackgroundRepeat? = nil,
            attachment: W3C.CSS.BackgroundAttachment? = nil,
            origin: W3C.CSS.BackgroundOrigin? = nil,
            clip: W3C.CSS.BackgroundClip? = nil,
            color: W3C.CSS.Color? = nil
        ) {
            self.image = image
            self.position = position
            self.size = size
            self.repeat = `repeat`
            self.attachment = attachment
            self.origin = origin
            self.clip = clip
            self.color = color
        }
    }
}
