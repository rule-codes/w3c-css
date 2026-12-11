public import W3C_CSS
import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS.BoxShadow {
    @frozen public struct Shadow: Sendable, Hashable, CustomStringConvertible {

        public let offsetX: W3C.CSS.Length

        public let offsetY: W3C.CSS.Length

        public let blurRadius: W3C.CSS.Length?

        public let spreadRadius: W3C.CSS.Length?

        public let color: W3C.CSS.Color?

        public let isInset: Bool

        public init(
            offsetX: W3C.CSS.Length,
            offsetY: W3C.CSS.Length,
            blurRadius: W3C.CSS.Length? = nil,
            spreadRadius: W3C.CSS.Length? = nil,
            color: W3C.CSS.Color? = nil,
            isInset: Bool = false
        ) {
            self.offsetX = offsetX
            self.offsetY = offsetY
            self.blurRadius = blurRadius
            self.spreadRadius = spreadRadius
            self.color = color
            self.isInset = isInset
        }
    }
}
