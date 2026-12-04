public import W3C_CSS_Shared

extension W3C.CSS {
    public struct ColorInterpolationMethod: Sendable, Hashable, CustomStringConvertible {

        private let colorSpace: String
        private let hueMethod: String?

        public init(colorSpace: String, hueMethod: String? = nil) {
            self.colorSpace = colorSpace
            self.hueMethod = hueMethod
        }
    }
}

extension W3C.CSS.ColorInterpolationMethod {

    public static func rectangular(_ space: RectangularColorSpace) -> Self {
        Self(colorSpace: space.rawValue)
    }

    public static func polar(
        _ space: PolarColorSpace,
        _ method: HueInterpolationMethod? = nil
    ) -> Self {
        Self(colorSpace: space.rawValue, hueMethod: method?.rawValue)
    }

    public static func custom(_ profile: String) -> Self {
        Self(colorSpace: W3C.CSSOM.String(profile).description)
    }

    public var description: String {
        guard let hueMethod else {
            return "in \(colorSpace)"
        }
        return "in \(colorSpace) \(hueMethod)"
    }
}

extension W3C.CSS.ColorInterpolationMethod.RectangularColorSpace {
    public var description: String { rawValue }
}

extension W3C.CSS.ColorInterpolationMethod.PolarColorSpace {
    public var description: String { rawValue }
}

extension W3C.CSS.ColorInterpolationMethod.HueInterpolationMethod {
    public var description: String { rawValue }
}
