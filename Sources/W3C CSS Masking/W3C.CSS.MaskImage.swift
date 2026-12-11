public import W3C_CSS
public import W3C_CSS_Images
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MaskImage: Property {

        case none

        case single(Image)

        case multiple([Image])

        case global(Global)

        public init(_ image: Image) {
            self = .single(image)
        }

        public init(_ images: [Image]) {
            self =
                if images.count == 1 {
                    .single(images[0])
                } else {
                    .multiple(images)
                }
        }
    }
}

extension W3C.CSS.MaskImage {
    public static let property: String = "mask-image"
}

extension W3C.CSS.MaskImage: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .single(let image):
            return image.description

        case .multiple(let images):
            return W3C.CSS.Serialization.joined(images, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MaskImage {

    public static let `default` = W3C.CSS.MaskImage.none

    public static func url(_ url: W3C.CSSOM.Url) -> W3C.CSS.MaskImage {
        W3C.CSS.MaskImage.single(.url(url))
    }

    public static func gradientString(_ gradient: W3C.CSS.Gradient) -> W3C.CSS.MaskImage {
        W3C.CSS.MaskImage(.gradient(gradient))
    }

    public static func linearGradient(_ stops: [W3C.CSS.Color]) -> W3C.CSS.MaskImage {
        W3C.CSS.MaskImage(.linearGradient(stops))
    }

    public static func linearGradient(
        to side: W3C.CSS.Gradient.Direction.Side,
        stops: [W3C.CSS.Color]
    ) -> W3C.CSS.MaskImage {

        W3C.CSS.MaskImage.single(.linearGradient(to: side, stops: stops))
    }

    public static func radialGradient(_ stops: [W3C.CSS.Color]) -> W3C.CSS.MaskImage {
        W3C.CSS.MaskImage(.radialGradient(stops))
    }

    public static func conicGradient(from angle: W3C.CSS.Angle, stops: [W3C.CSS.Color]) -> W3C.CSS.MaskImage {
        W3C.CSS.MaskImage(.conicGradient(from: angle, stops: stops))
    }

    public static func values(_ images: [W3C.CSS.Image]) -> W3C.CSS.MaskImage {
        W3C.CSS.MaskImage(images)
    }

    public static func values(_ images: W3C.CSS.Image...) -> W3C.CSS.MaskImage {
        values(images)
    }
}
