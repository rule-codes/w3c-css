public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.BorderImage {
    public struct Outset: Sendable, Hashable {

        public let top: OutsetValue

        public let right: OutsetValue?

        public let bottom: OutsetValue?

        public let left: OutsetValue?

        public init(_ value: OutsetValue) {
            self.top = value
            self.right = nil
            self.bottom = nil
            self.left = nil
        }

        public init(
            _ top: OutsetValue,
            _ right: OutsetValue,
            _ bottom: OutsetValue,
            _ left: OutsetValue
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
