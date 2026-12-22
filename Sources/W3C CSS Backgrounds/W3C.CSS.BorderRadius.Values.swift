public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.BorderRadius {
    @frozen public struct Values: Sendable, Hashable, CustomStringConvertible {

        public let horizontal: [W3C.CSS.LengthPercentage]

        public let vertical: [W3C.CSS.LengthPercentage]?

        public init(horizontal: [W3C.CSS.LengthPercentage], vertical: [W3C.CSS.LengthPercentage]? = nil) {
            self.horizontal = Values.expandRadii(horizontal)
            self.vertical = vertical.map(Values.expandRadii)
        }

        public init(_ radius: W3C.CSS.LengthPercentage) {
            self.init(corners: [radius, radius, radius, radius])
        }

        public init(_ first: W3C.CSS.LengthPercentage, _ second: W3C.CSS.LengthPercentage) {
            self.init(corners: [first, second, first, second])
        }

        public init(
            _ first: W3C.CSS.LengthPercentage,
            _ second: W3C.CSS.LengthPercentage,
            _ third: W3C.CSS.LengthPercentage
        ) {
            self.init(corners: [first, second, third, second])
        }

        public init(
            _ topLeft: W3C.CSS.LengthPercentage,
            _ topRight: W3C.CSS.LengthPercentage,
            _ bottomRight: W3C.CSS.LengthPercentage,
            _ bottomLeft: W3C.CSS.LengthPercentage
        ) {
            self.init(corners: [topLeft, topRight, bottomRight, bottomLeft])
        }

        public init(horizontal: W3C.CSS.LengthPercentage, vertical: W3C.CSS.LengthPercentage) {
            self.init(
                corners: [horizontal, horizontal, horizontal, horizontal],
                vertical: [vertical, vertical, vertical, vertical]
            )
        }

        private init(corners: [W3C.CSS.LengthPercentage], vertical: [W3C.CSS.LengthPercentage]? = nil) {
            self.horizontal = corners
            self.vertical = vertical
        }
    }
}

extension W3C.CSS.BorderRadius.Values {

    fileprivate static func expandRadii(_ radii: [W3C.CSS.LengthPercentage]) -> [W3C.CSS.LengthPercentage] {
        switch radii.count {
        case 0:
            return [.px(0), .px(0), .px(0), .px(0)]

        case 1:
            return [radii[0], radii[0], radii[0], radii[0]]

        case 2:
            return [radii[0], radii[1], radii[0], radii[1]]

        case 3:
            return [radii[0], radii[1], radii[2], radii[1]]

        case 4:
            return radii

        default:

            return Array(radii.prefix(4))
        }
    }

    public var description: String {
        guard let vertical, !vertical.isEmpty else {

            return formatCSSValues(horizontal)
        }

        return "\(formatCSSValues(horizontal)) / \(formatCSSValues(vertical))"
    }

    fileprivate func formatCSSValues(_ values: [W3C.CSS.LengthPercentage]) -> String {
        guard !values.isEmpty else { return "" }

        if values.count == 4 {
            let topLeft = values[0]
            let topRight = values[1]
            let bottomRight = values[2]
            let bottomLeft = values[3]

            if topLeft == topRight && topRight == bottomRight && bottomRight == bottomLeft {

                return topLeft.description
            } else if topLeft == bottomRight && topRight == bottomLeft {

                return "\(topLeft.description) \(topRight.description)"
            } else if topRight == bottomLeft {

                return
                    "\(topLeft.description) \(topRight.description) \(bottomRight.description)"
            }
        }

        return W3C.CSS.Serialization.joined(values, separator: " ")
    }
}
