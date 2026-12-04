public import W3C
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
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
}

extension W3C.CSS.Gradient {

    public enum Direction: Sendable, Hashable, W3C.CSS.AngleConvertible {

        case angle(W3C.CSS.Angle)

        case to(Side)
    }
}

extension W3C.CSS.Gradient.Direction {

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

extension W3C.CSS.Gradient {

    public struct ColorStop: Sendable, Hashable {

        public let color: W3C.CSS.Color

        public let position: W3C.CSS.LengthPercentage?

        public init(_ color: W3C.CSS.Color, at position: W3C.CSS.LengthPercentage? = nil) {
            self.color = color
            self.position = position
        }
    }
}

extension W3C.CSS.Gradient {

    public struct RadialOptions: Sendable, Hashable {

        public let shape: Shape?

        public let size: Size?

        public let position: W3C.CSS.Position?

        public init(shape: Shape? = nil, size: Size? = nil, at position: W3C.CSS.Position? = nil) {
            self.shape = shape
            self.size = size
            self.position = position
        }
    }
}

extension W3C.CSS.Gradient.RadialOptions {

    public enum Shape: String, Sendable, Hashable {

        case circle

        case ellipse
    }
}

extension W3C.CSS.Gradient.RadialOptions {

    public enum Size: Sendable, Hashable {

        case keyword(Keyword)

        case explicit(radius: W3C.CSS.LengthPercentage)

        case elliptical(radiusX: W3C.CSS.LengthPercentage, radiusY: W3C.CSS.LengthPercentage)
    }
}

extension W3C.CSS.Gradient.RadialOptions.Size {

    public enum Keyword: String, Sendable, Hashable {

        case closestSide = "closest-side"

        case closestCorner = "closest-corner"

        case farthestSide = "farthest-side"

        case farthestCorner = "farthest-corner"
    }
}

extension W3C.CSS.Gradient: CustomStringConvertible {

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
        _ interpolation: W3C.CSS.ColorInterpolationMethod?,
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

    private static func conic(_ angle: W3C.CSS.Angle?, _ position: W3C.CSS.Position?) -> [String?] {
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

extension W3C.CSS.Gradient {

    public static func linearGradient(to side: Direction.Side, colors: [W3C.CSS.Color]) -> W3C.CSS.Gradient {
        return .linear(
            direction: .to(side),
            colorStops: colors.map { ColorStop($0) }
        )
    }

    public static func linearGradient(angle: W3C.CSS.Angle, colors: [W3C.CSS.Color]) -> W3C.CSS.Gradient {
        return .linear(
            direction: .angle(angle),
            colorStops: colors.map { ColorStop($0) }
        )
    }

    public static func radialGradient(colors: [W3C.CSS.Color]) -> W3C.CSS.Gradient {
        return .radial(
            options: nil,
            colorStops: colors.map { ColorStop($0) }
        )
    }

    public static func radialGradient(
        shape: RadialOptions.Shape,
        size: RadialOptions.Size? = nil,
        at position: W3C.CSS.Position? = nil,
        colors: [W3C.CSS.Color]
    ) -> W3C.CSS.Gradient {
        return .radial(
            options: RadialOptions(shape: shape, size: size, at: position),
            colorStops: colors.map { ColorStop($0) }
        )
    }

    public static func conicGradient(colors: [W3C.CSS.Color]) -> W3C.CSS.Gradient {
        return .conic(
            angle: nil,
            at: nil,
            colorStops: colors.map { ColorStop($0) }
        )
    }

    public static func conicGradient(
        from angle: W3C.CSS.Angle? = nil,
        at position: W3C.CSS.Position? = nil,
        colors: [W3C.CSS.Color]
    ) -> W3C.CSS.Gradient {
        return .conic(
            angle: angle,
            at: position,
            colorStops: colors.map { ColorStop($0) }
        )
    }
}
