import Product_Macro
public import W3C_CSS
import W3C_CSS_Color
public import W3C_CSS_Images
public import W3C_CSS_Values

extension W3C.CSS.Background {
    // UNFROZEN: a record of parts; later CSS levels add parts
    @Memberwise
    public struct Layer: Sendable, Hashable {

        public var image: W3C.CSS.Image? = nil

        public var position: W3C.CSS.BackgroundPosition? = nil

        public var size: W3C.CSS.BackgroundSize? = nil

        public var `repeat`: W3C.CSS.BackgroundRepeat? = nil

        public var attachment: W3C.CSS.BackgroundAttachment? = nil

        public var origin: W3C.CSS.BackgroundOrigin? = nil

        public var clip: W3C.CSS.BackgroundClip? = nil

        public var color: W3C.CSS.Color? = nil
    }
}
