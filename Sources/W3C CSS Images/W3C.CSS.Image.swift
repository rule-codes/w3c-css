public import W3C_CSS
public import W3C_CSS_Values
import W3C_CSS_Variables

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public indirect enum Image: Sendable, Hashable {

        case url(W3C.CSSOM.Url)

        case gradient(W3C.CSS.Gradient)

        case element(id: String)

        case crossFade(percentage: Percentage, from: Image, to: Image)

        case imageSet(images: [ImageSetItem])

        case paint(name: String, arguments: [String] = [])

        case none

        case substitution(W3C.CSS.Substitution)
    }
}

extension W3C.CSS.Image: W3C.CSS.SubstitutionConvertible {}

extension W3C.CSS.Image: CustomStringConvertible {

    public var description: String {
        switch self {
        case .url(let url):
            return url.description

        case .gradient(let gradientString):
            return gradientString.description

        case .element(let id):
            return "element(#\(id))"

        case .crossFade(let percentage, let from, let to):
            return "cross-fade(\(percentage) \(from), \(to))"

        case .imageSet(let images):
            let imageParts = images.map { "\($0.url.description) \($0.resolution)" }
            return "image-set(\(imageParts.joined(separator: ", ")))"

        case .paint(let name, let arguments):
            guard arguments.isEmpty else {
                return "paint(\(name), \(arguments.joined(separator: ", ")))"
            }
            return "paint(\(name))"

        case .substitution(let substitution):
            return substitution.description

        case .none:
            return "none"
        }
    }
}

extension W3C.CSS.Image {

    public static func linearGradient(_ stops: [W3C.CSS.Color]) -> Self {
        return .gradient(
            W3C.CSS.Gradient.linear(direction: nil, colorStops: stops.map { W3C.CSS.Gradient.ColorStop($0) })
        )
    }

    public static func linearGradient(angle: W3C.CSS.Angle, stops: [W3C.CSS.Color]) -> Self {
        return .gradient(
            W3C.CSS.Gradient.linear(
                direction: .angle(angle),
                colorStops: stops.map { W3C.CSS.Gradient.ColorStop($0) }
            )
        )
    }

    public static func linearGradient(to side: W3C.CSS.Gradient.Direction.Side, stops: [W3C.CSS.Color]) -> Self {
        return .gradient(
            W3C.CSS.Gradient.linear(
                direction: .to(side),
                colorStops: stops.map { W3C.CSS.Gradient.ColorStop($0) }
            )
        )
    }

    public static func radialGradient(_ stops: [W3C.CSS.Color]) -> Self {
        return .gradient(
            W3C.CSS.Gradient.radial(
                options: nil,
                colorStops: stops.map { W3C.CSS.Gradient.ColorStop($0) }
            )
        )
    }

    public static func conicGradient(from angle: W3C.CSS.Angle, stops: [W3C.CSS.Color]) -> Self {
        return .gradient(
            W3C.CSS.Gradient.conic(
                angle: angle,
                at: nil,
                colorStops: stops.map { W3C.CSS.Gradient.ColorStop($0) }
            )
        )
    }

    public static func paint(_ name: String, arguments: [String] = []) -> Self {
        return .paint(name: name, arguments: arguments)
    }

    public static func imageSet(_ items: [(url: W3C.CSSOM.Url, resolution: String)]) -> Self {
        let imageItems = items.map { W3C.CSS.ImageSetItem(url: $0.url, resolution: $0.resolution) }
        return .imageSet(images: imageItems)
    }
}
