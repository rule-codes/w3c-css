public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Images
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Background: Property, ColorConvertible {

        case none

        case layer(Layer)

        case layers([Layer])

        case color(W3C.CSS.Color)

        case global(Global)
    }
}

extension W3C.CSS.Background {
    public static let property: String = "background"
}

extension W3C.CSS.Background {
}

extension W3C.CSS.Background.Layer {

    public static func color(_ color: W3C.CSS.Color) -> W3C.CSS.Background.Layer {
        W3C.CSS.Background.Layer(color: color)
    }

    public static func image(
        _ image: W3C.CSS.Image,
        position: W3C.CSS.BackgroundPosition? = nil,
        size: W3C.CSS.BackgroundSize? = nil,
        repeat: W3C.CSS.BackgroundRepeat? = nil,
        attachment: W3C.CSS.BackgroundAttachment? = nil,
        origin: W3C.CSS.BackgroundOrigin? = nil,
        clip: W3C.CSS.BackgroundClip? = nil
    ) -> W3C.CSS.Background.Layer {
        W3C.CSS.Background.Layer(
            image: image,
            position: position,
            size: size,
            repeat: `repeat`,
            attachment: attachment,
            origin: origin,
            clip: clip
        )
    }

}

extension W3C.CSS.Background: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .layer(let layer):
            return layer.description

        case .layers(let layers):
            if layers.isEmpty {
                return "none"
            }
            return W3C.CSS.Serialization.joined(layers, separator: ", ")

        case .color(let color):
            return color.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Background.Layer: CustomStringConvertible {

    public var description: String {
        var components: [String] = []

        if let image {
            components.append(image.description)
        }

        if let position {
            var positionStr = position.description
            if let size {
                positionStr += "/\(size.description)"
            }
            components.append(positionStr)
        } else if let size {

            components.append("0% 0%/\(size.description)")
        }

        if let repeatStyle = self.repeat {
            components.append(repeatStyle.description)
        }

        if let attachment {
            components.append(attachment.description)
        }

        if let origin {
            components.append(origin.description)
        }

        if let clip {
            components.append(clip.description)
        }

        if let color {
            components.append(color.description)
        }

        if components.isEmpty {
            return "none"
        }

        return components.joined(separator: " ")
    }
}

extension W3C.CSS.Background {

    public static func image(
        _ url: W3C.CSSOM.Url,
        position: W3C.CSS.BackgroundPosition? = nil,
        size: W3C.CSS.BackgroundSize? = nil,
        repeat: W3C.CSS.BackgroundRepeat? = nil
    ) -> W3C.CSS.Background {
        .layer(Layer.image(.url(url), position: position, size: size, repeat: `repeat`))
    }
}
