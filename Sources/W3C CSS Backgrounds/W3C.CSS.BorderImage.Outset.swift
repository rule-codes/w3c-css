public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.BorderImage {
    @frozen public struct Outset: Sendable, Hashable {

        public let top: Value

        public let right: Value?

        public let bottom: Value?

        public let left: Value?

        public init(_ value: Value) {
            self.top = value
            self.right = nil
            self.bottom = nil
            self.left = nil
        }

        public init(
            _ top: Value,
            _ right: Value,
            _ bottom: Value,
            _ left: Value
        ) {
            self.top = top
            self.right = right
            self.bottom = bottom
            self.left = left
        }
    }
}

extension W3C.CSS.BorderImage.Outset {

    public static func number(_ number: W3C.CSS.Number) -> W3C.CSS.BorderImage.Outset {
        return W3C.CSS.BorderImage.Outset(.number(number))
    }
}

extension W3C.CSS.BorderImage.Outset: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.BorderImage.Outset {
        W3C.CSS.BorderImage.Outset(.length(length))
    }
}
