public import W3C_CSS

extension W3C.CSS {

    @frozen public struct Pixels: Sendable, Hashable, Comparable {

        public var count: Int

        public init(_ count: some BinaryInteger) {
            self.count = Int(clamping: count)
        }

        public init?(exactly value: Double) {
            guard let count = Int(exactly: value) else { return nil }
            self.count = count
        }
    }
}

extension W3C.CSS.Pixels: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self.init(value)
    }
}

extension W3C.CSS.Pixels: CustomStringConvertible {

    public var description: String {
        "\(count)px"
    }
}

extension W3C.CSS.Length {

    public init(_ pixels: W3C.CSS.Pixels) {
        self = .length(Double(pixels.count), .px)
    }
}

extension W3C.CSS.Pixels {

    public static func < (lhs: W3C.CSS.Pixels, rhs: W3C.CSS.Pixels) -> Bool {
        lhs.count < rhs.count
    }
}
