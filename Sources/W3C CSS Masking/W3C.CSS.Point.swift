public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public struct Point: Sendable, Hashable {
        public let x: LengthPercentage
        public let y: LengthPercentage

        public init(x: LengthPercentage, y: LengthPercentage) {
            self.x = x
            self.y = y
        }
    }
}
