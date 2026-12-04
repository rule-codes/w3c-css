public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.BorderImage {
    public struct Width: Sendable, Hashable {

        public let top: WidthValue

        public let right: WidthValue?

        public let bottom: WidthValue?

        public let left: WidthValue?

        public init(_ value: WidthValue) {
            self.top = value
            self.right = nil
            self.bottom = nil
            self.left = nil
        }

        public init(
            _ top: WidthValue,
            _ right: WidthValue,
            _ bottom: WidthValue,
            _ left: WidthValue
        ) {
            self.top = top
            self.right = right
            self.bottom = bottom
            self.left = left
        }
    }
}

extension W3C.CSS.BorderImage.Width {

    public static func number(_ number: W3C.CSS.Number) -> W3C.CSS.BorderImage.Width {
        return W3C.CSS.BorderImage.Width(.number(number))
    }

    public static let auto = W3C.CSS.BorderImage.Width(.auto)
}

extension W3C.CSS.BorderImage.Width: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.BorderImage.Width {
        W3C.CSS.BorderImage.Width(.length(length))
    }
}
