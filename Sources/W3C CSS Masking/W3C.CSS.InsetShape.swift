import Product_Macro
public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @Memberwise
    @frozen public struct InsetShape: Sendable, Hashable {

        public var top: LengthPercentage

        public var right: LengthPercentage

        public var bottom: LengthPercentage

        public var left: LengthPercentage

        public var borderRadius: LengthPercentage? = nil

        public init(all: LengthPercentage, borderRadius: LengthPercentage? = nil) {
            self.top = all
            self.right = all
            self.bottom = all
            self.left = all
            self.borderRadius = borderRadius
        }
    }
}
