public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.BorderRadius {
    public struct Values: Sendable, Hashable, CustomStringConvertible {

        public let horizontal: [W3C.CSS.LengthPercentage]

        public let vertical: [W3C.CSS.LengthPercentage]?

        public init(horizontal: [W3C.CSS.LengthPercentage], vertical: [W3C.CSS.LengthPercentage]? = nil) {
            self.horizontal = Values.expandRadii(horizontal)
            self.vertical = vertical.map(Values.expandRadii)
        }

        public init(_ radius: W3C.CSS.LengthPercentage) {
            self.init(horizontal: [radius])
        }

        public init(_ first: W3C.CSS.LengthPercentage, _ second: W3C.CSS.LengthPercentage) {
            self.init(horizontal: [first, second])
        }

        public init(
            _ first: W3C.CSS.LengthPercentage,
            _ second: W3C.CSS.LengthPercentage,
            _ third: W3C.CSS.LengthPercentage
        ) {
            self.init(horizontal: [first, second, third])
        }

        public init(
            _ topLeft: W3C.CSS.LengthPercentage,
            _ topRight: W3C.CSS.LengthPercentage,
            _ bottomRight: W3C.CSS.LengthPercentage,
            _ bottomLeft: W3C.CSS.LengthPercentage
        ) {
            self.init(horizontal: [topLeft, topRight, bottomRight, bottomLeft])
        }

        public init(horizontal: W3C.CSS.LengthPercentage, vertical: W3C.CSS.LengthPercentage) {
            self.init(horizontal: [horizontal], vertical: [vertical])
        }
    }
}
