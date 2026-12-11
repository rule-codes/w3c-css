public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ShapeOutside: Property {

        case none

        case box(ShapeBox)

        case shape(BasicShape)

        case shapeWithBox(BasicShape, ShapeBox)

        case image(url: W3C.CSSOM.Url)

        case global(Global)
    }
}

extension W3C.CSS.ShapeOutside {
    public static let property: String = "shape-outside"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .box(let shapeBox):
            return shapeBox.rawValue

        case .shape(let shape):
            return shape.description

        case .shapeWithBox(let shape, let shapeBox):
            return "\(shape.description) \(shapeBox.rawValue)"

        case .image(let url):
            return url.description

        case .global(let global):
            return global.description
        }
    }

    public static func circle(radius: W3C.CSS.LengthPercentage, box: ShapeBox? = nil) -> Self {
        let shape = W3C.CSS.BasicShape.circle(radius: .lengthPercentage(radius), at: nil)
        guard let box else {
            return .shape(shape)
        }
        return .shapeWithBox(shape, box)
    }

    public static func ellipse(
        radiusX: W3C.CSS.LengthPercentage,
        radiusY: W3C.CSS.LengthPercentage,
        box: ShapeBox? = nil
    ) -> Self {
        let shape = W3C.CSS.BasicShape.ellipse(
            radiusX: .lengthPercentage(radiusX),
            radiusY: .lengthPercentage(radiusY),
            at: nil
        )
        guard let box else {
            return .shape(shape)
        }
        return .shapeWithBox(shape, box)
    }

    public static func polygon(_ points: [(Double, Double)], box: ShapeBox? = nil) -> Self {
        let polygonPoints = points.map { x, y -> (W3C.CSS.LengthPercentage, W3C.CSS.LengthPercentage) in
            (
                W3C.CSS.LengthPercentage.percentage(.init(floatLiteral: x)),
                .percentage(.init(floatLiteral: y))
            )
        }

        let shape = W3C.CSS.BasicShape.polygon(points: polygonPoints)
        guard let box else {
            return .shape(shape)
        }
        return .shapeWithBox(shape, box)
    }
}
