public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ImageOrientation: Property {

        case none

        case fromImage

        case angle(Angle, flip: Bool)

        case global(Global)
    }
}

extension W3C.CSS.ImageOrientation {
    public static let property: String = "image-orientation"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .fromImage:
            return "from-image"

        case .angle(let angle, let flip):
            return flip ? "\(angle) flip" : angle.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.ImageOrientation {

    public static var rotate90: W3C.CSS.ImageOrientation {
        .angle(.deg(90), flip: false)
    }

    public static var rotate180: W3C.CSS.ImageOrientation {
        .angle(.deg(180), flip: false)
    }

    public static var rotate270: W3C.CSS.ImageOrientation {
        .angle(.deg(270), flip: false)
    }

    public static var rotate90Flip: W3C.CSS.ImageOrientation {
        .angle(.deg(90), flip: true)
    }

    public static var flip: W3C.CSS.ImageOrientation {
        .angle(.deg(0), flip: true)
    }
}
