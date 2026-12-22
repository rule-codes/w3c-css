public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum BasicShape: Sendable, Hashable {

        case inset(
            top: LengthPercentage,
            right: LengthPercentage,
            bottom: LengthPercentage,
            left: LengthPercentage,
            borderRadius: String?
        )

        case xywh(
            x: LengthPercentage,
            y: LengthPercentage,
            width: LengthPercentage,
            height: LengthPercentage,
            borderRadius: String?
        )

        case rect(
            top: LengthPercentage,
            right: LengthPercentage,
            bottom: LengthPercentage,
            left: LengthPercentage,
            borderRadius: String?
        )

        case circle(radius: ShapeRadius?, at: Position?)

        case ellipse(radiusX: ShapeRadius?, radiusY: ShapeRadius?, at: Position?)

        case polygon(fillRule: FillRule? = nil, points: [PolygonPoint])

        case path(fillRule: FillRule? = nil, pathData: String)
    }
}

extension W3C.CSS.BasicShape: CustomStringConvertible {

    public var description: String {
        switch self {
        case .inset(let top, let right, let bottom, let left, let borderRadius):
            return W3C.CSS.Serialization.function("inset") { text in
                text += top.description
                W3C.CSS.Serialization.append(right.description, to: &text)
                W3C.CSS.Serialization.append(bottom.description, to: &text)
                W3C.CSS.Serialization.append(left.description, to: &text)
                if let borderRadius { W3C.CSS.Serialization.append(borderRadius, after: " round ", to: &text) }
            }

        case .xywh(let x, let y, let width, let height, let borderRadius):
            return W3C.CSS.Serialization.function("xywh") { text in
                text += x.description
                W3C.CSS.Serialization.append(y.description, to: &text)
                W3C.CSS.Serialization.append(width.description, to: &text)
                W3C.CSS.Serialization.append(height.description, to: &text)
                if let borderRadius { W3C.CSS.Serialization.append(borderRadius, after: " round ", to: &text) }
            }

        case .rect(let top, let right, let bottom, let left, let borderRadius):
            return W3C.CSS.Serialization.function("rect") { text in
                text += top.description
                W3C.CSS.Serialization.append(right.description, to: &text)
                W3C.CSS.Serialization.append(bottom.description, to: &text)
                W3C.CSS.Serialization.append(left.description, to: &text)
                if let borderRadius { W3C.CSS.Serialization.append(borderRadius, after: " round ", to: &text) }
            }

        case .circle(let radius, let position):
            var result = "circle("
            if let r = radius {
                result += r.description
            }
            if let pos = position {
                result += result.hasSuffix("(") ? "at \(pos)" : " at \(pos)"
            }
            result += ")"
            return result

        case .ellipse(let rx, let ry, let position):
            var result = "ellipse("
            if let radiusX = rx, let radiusY = ry {
                result += "\(radiusX) \(radiusY)"
            }
            if let pos = position {
                result += result.hasSuffix("(") ? "at \(pos)" : " at \(pos)"
            }
            result += ")"
            return result

        case .polygon(let fillRule, let points):
            var result = "polygon("
            if let fillRule {
                result += "\(fillRule.rawValue), "
            }
            result += W3C.CSS.Serialization.joined(points, separator: ", ") { "\($0.x) \($0.y)" }
            result += ")"
            return result

        case .path(let fillRule, let pathData):
            var result = "path("
            if let fillRule {
                result += "\(fillRule.rawValue), "
            }
            result += W3C.CSSOM.String(pathData).description + ")"
            return result
        }
    }
}

extension W3C.CSS.BasicShape.ShapeRadius: CustomStringConvertible {

    public var description: String {
        switch self {
        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .closestSide:
            return "closest-side"

        case .farthestSide:
            return "farthest-side"
        }
    }
}

extension W3C.CSS.BasicShape {
}

extension W3C.CSS.BasicShape {

    public static func polygon(
        fillRule: FillRule? = nil,
        points: [(W3C.CSS.LengthPercentage, W3C.CSS.LengthPercentage)]
    ) -> Self {
        let polygonPoints = points.map { PolygonPoint($0.0, $0.1) }
        return .polygon(fillRule: fillRule, points: polygonPoints)
    }
}
