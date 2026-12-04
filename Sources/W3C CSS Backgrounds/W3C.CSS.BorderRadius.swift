public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum BorderRadius: Property {

        case values(Values)

        case global(Global)
    }
}

extension W3C.CSS.BorderRadius {

    public struct Values: Sendable, Hashable, CustomStringConvertible {

        public let horizontal: [W3C.CSS.LengthPercentage]

        public let vertical: [W3C.CSS.LengthPercentage]?

        public init(horizontal: [W3C.CSS.LengthPercentage], vertical: [W3C.CSS.LengthPercentage]? = nil) {
            self.horizontal = Values.expandRadii(horizontal)
            self.vertical = vertical.map(Values.expandRadii)
        }

        public init(_ radius: W3C.CSS.LengthPercentage) {
            self.init(horizontal: [radius])
        }

        public init(_ first: W3C.CSS.LengthPercentage, _ second: W3C.CSS.LengthPercentage) {
            self.init(horizontal: [first, second])
        }

        public init(
            _ first: W3C.CSS.LengthPercentage,
            _ second: W3C.CSS.LengthPercentage,
            _ third: W3C.CSS.LengthPercentage
        ) {
            self.init(horizontal: [first, second, third])
        }

        public init(
            _ topLeft: W3C.CSS.LengthPercentage,
            _ topRight: W3C.CSS.LengthPercentage,
            _ bottomRight: W3C.CSS.LengthPercentage,
            _ bottomLeft: W3C.CSS.LengthPercentage
        ) {
            self.init(horizontal: [topLeft, topRight, bottomRight, bottomLeft])
        }

        public init(horizontal: W3C.CSS.LengthPercentage, vertical: W3C.CSS.LengthPercentage) {
            self.init(horizontal: [horizontal], vertical: [vertical])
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
            return [radii[0], radii[1], radii[2], radii[3]]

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

        return values.map { $0.description }.joined(separator: " ")
    }
}

extension W3C.CSS.BorderRadius {
    public static let property: String = "border-radius"

    public init(radius: W3C.CSS.LengthPercentage) {
        self = .values(Values(radius))
    }

    public init(_ horizontal: [W3C.CSS.LengthPercentage], _ vertical: [W3C.CSS.LengthPercentage]? = nil) {
        if let vertical, !vertical.isEmpty {
            self = .values(Values(horizontal: horizontal, vertical: vertical))
        } else {
            switch horizontal.count {
            case 0:
                self = .values(Values(.px(0)))

            case 1:
                self = .values(Values(horizontal[0]))

            case 2:
                self = .values(Values(horizontal[0], horizontal[1]))

            case 3:
                self = .values(Values(horizontal[0], horizontal[1], horizontal[2]))

            case 4:
                self = .values(Values(horizontal[0], horizontal[1], horizontal[2], horizontal[3]))

            default:

                self = .values(Values(horizontal[0], horizontal[1], horizontal[2], horizontal[3]))
            }
        }
    }

}

extension W3C.CSS.BorderRadius: W3C.CSS.LengthPercentageConvertible {
    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.BorderRadius {
        .values(.init(value))
    }
}

extension W3C.CSS.BorderRadius: CustomStringConvertible {

    public var description: String {
        switch self {
        case .values(let values):
            return values.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderRadius {

    public static func elliptical(
        _ horizontal: W3C.CSS.LengthPercentage,
        _ vertical: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.BorderRadius {
        .values(Values(horizontal: horizontal, vertical: vertical))
    }

    public static func uniform(_ radius: W3C.CSS.LengthPercentage) -> W3C.CSS.BorderRadius {
        .values(Values(radius))
    }
}
