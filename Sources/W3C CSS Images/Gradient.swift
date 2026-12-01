public import W3C_CSS_Values

public enum Gradient: Sendable, Hashable {

    case linear(
        direction: Direction?,
        colorStops: [ColorStop],
        interpolation: ColorInterpolationMethod? = nil
    )

    case repeatingLinear(
        direction: Direction?,
        colorStops: [ColorStop],
        interpolation: ColorInterpolationMethod? = nil
    )

    case radial(
        options: RadialOptions?,
        colorStops: [ColorStop],
        interpolation: ColorInterpolationMethod? = nil
    )

    case repeatingRadial(
        options: RadialOptions?,
        colorStops: [ColorStop],
        interpolation: ColorInterpolationMethod? = nil
    )

    case conic(
        angle: Angle?,
        at: Position?,
        colorStops: [ColorStop],
        interpolation: ColorInterpolationMethod? = nil
    )

    case repeatingConic(
        angle: Angle?,
        at: Position?,
        colorStops: [ColorStop],
        interpolation: ColorInterpolationMethod? = nil
    )
}

extension Gradient {

    public enum Direction: Sendable, Hashable, AngleConvertible {

        case angle(Angle)

        case to(Side)
    }
}

extension Gradient.Direction {

    public enum Side: String, Sendable, Hashable, CaseIterable {

        case top

        case right

        case bottom

        case left

        case topRight = "top right"

        case bottomRight = "bottom right"

        case bottomLeft = "bottom left"

        case topLeft = "top left"
    }
}

extension Gradient {

    public struct ColorStop: Sendable, Hashable {

        public let color: Color

        public let position: LengthPercentage?

        public init(_ color: W3C_CSS_Values::Color, at position: LengthPercentage? = nil) {
            self.color = color
            self.position = position
        }
    }
}

extension Gradient {

    public struct RadialOptions: Sendable, Hashable {

        public let shape: Shape?

        public let size: Size?

        public let position: Position?

        public init(shape: Shape? = nil, size: Size? = nil, at position: Position? = nil) {
            self.shape = shape
            self.size = size
            self.position = position
        }
    }
}

extension Gradient.RadialOptions {

    public enum Shape: String, Sendable, Hashable {

        case circle

        case ellipse
    }
}

extension Gradient.RadialOptions {

    public enum Size: Sendable, Hashable {

        case keyword(Keyword)

        case explicit(radius: LengthPercentage)

        case elliptical(radiusX: LengthPercentage, radiusY: LengthPercentage)
    }
}

extension Gradient.RadialOptions.Size {

    public enum Keyword: String, Sendable, Hashable {

        case closestSide = "closest-side"

        case closestCorner = "closest-corner"

        case farthestSide = "farthest-side"

        case farthestCorner = "farthest-corner"
    }
}

extension Gradient: CustomStringConvertible {

    /// The gradient's function: its shape and its color interpolation method as one space-separated part
    /// before the first comma, then the color stops (CSS Images Level 4, section 3).
    public var description: String {
        switch self {
        case .linear(let direction, let colorStops, let interpolation):
            return function("linear-gradient", [direction.map(Self.direction)], interpolation, colorStops)

        case .repeatingLinear(let direction, let colorStops, let interpolation):
            return function("repeating-linear-gradient", [direction.map(Self.direction)], interpolation, colorStops)

        case .radial(let options, let colorStops, let interpolation):
            return function("radial-gradient", Self.radial(options), interpolation, colorStops)

        case .repeatingRadial(let options, let colorStops, let interpolation):
            return function("repeating-radial-gradient", Self.radial(options), interpolation, colorStops)

        case .conic(let angle, let position, let colorStops, let interpolation):
            return function("conic-gradient", Self.conic(angle, position), interpolation, colorStops)

        case .repeatingConic(let angle, let position, let colorStops, let interpolation):
            return function("repeating-conic-gradient", Self.conic(angle, position), interpolation, colorStops)
        }
    }

    private func function(
        _ name: String,
        _ shape: [String?],
        _ interpolation: ColorInterpolationMethod?,
        _ colorStops: [ColorStop]
    ) -> String {
        let prelude = (shape + [interpolation?.description]).compactMap { $0 }.joined(separator: " ")
        return name + "(" + (prelude.isEmpty ? "" : prelude + ", ") + formatColorStops(colorStops) + ")"
    }

    private static func direction(_ direction: Direction) -> String {
        switch direction {
        case .angle(let angle): angle.description
        case .to(let side): "to \(side.rawValue)"
        }
    }

    private static func radial(_ options: RadialOptions?) -> [String?] {
        guard let options else { return [] }
        let size: String? =
            switch options.size {
            case nil: nil
            case .keyword(let keyword): keyword.rawValue
            case .explicit(let radius): radius.description
            case .elliptical(let radiusX, let radiusY): "\(radiusX) \(radiusY)"
            }
        return [options.shape?.rawValue, size, options.position.map { "at \($0)" }]
    }

    private static func conic(_ angle: Angle?, _ position: Position?) -> [String?] {
        [angle.map { "from \($0)" }, position.map { "at \($0)" }]
    }

    private func formatColorStops(_ stops: [ColorStop]) -> String {
        return stops.map { stop in
            guard let position = stop.position else {
                return stop.color.description
            }
            return "\(stop.color) \(position)"
        }.joined(separator: ", ")
    }
}

extension Gradient {

    public static func linearGradient(to side: Direction.Side, colors: [Color]) -> Gradient {
        return .linear(
            direction: .to(side),
            colorStops: colors.map { ColorStop($0) }
        )
    }

    public static func linearGradient(angle: Angle, colors: [Color]) -> Gradient {
        return .linear(
            direction: .angle(angle),
            colorStops: colors.map { ColorStop($0) }
        )
    }

    public static func radialGradient(colors: [Color]) -> Gradient {
        return .radial(
            options: nil,
            colorStops: colors.map { ColorStop($0) }
        )
    }

    public static func radialGradient(
        shape: RadialOptions.Shape,
        size: RadialOptions.Size? = nil,
        at position: Position? = nil,
        colors: [Color]
    ) -> Gradient {
        return .radial(
            options: RadialOptions(shape: shape, size: size, at: position),
            colorStops: colors.map { ColorStop($0) }
        )
    }

    public static func conicGradient(colors: [Color]) -> Gradient {
        return .conic(
            angle: nil,
            at: nil,
            colorStops: colors.map { ColorStop($0) }
        )
    }

    public static func conicGradient(
        from angle: Angle? = nil,
        at position: Position? = nil,
        colors: [Color]
    ) -> Gradient {
        return .conic(
            angle: angle,
            at: position,
            colorStops: colors.map { ColorStop($0) }
        )
    }
}
