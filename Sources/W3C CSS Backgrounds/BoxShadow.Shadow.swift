import Product_Macro
public import W3C_CSS
import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS.BoxShadow {
    @Memberwise
    @frozen public struct Shadow: Sendable, Hashable, CustomStringConvertible {

        public let offsetX: W3C.CSS.Length

        public let offsetY: W3C.CSS.Length

        @Default(nil) public let blurRadius: W3C.CSS.Length?

        @Default(nil) public let spreadRadius: W3C.CSS.Length?

        @Default(nil) public let color: W3C.CSS.Color?

        @Default(false) public let isInset: Bool
    }
}
