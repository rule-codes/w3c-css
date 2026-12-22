public import W3C
public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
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

extension W3C.CSS.Gradient: CustomStringConvertible {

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
        W3C.CSS.Serialization.function(name) { text in
            var separator = ""
            for part in shape {
                guard let part else { continue }
                text += separator
                text += part
                separator = " "
            }
            if let interpolation {
                text += separator
                text += interpolation.description
                separator = " "
            }
            if !separator.isEmpty { text += ", " }
            separator = ""
            for stop in colorStops {
                text += separator
                text += stop.color.description
                if let position = stop.position { W3C.CSS.Serialization.append(position.description, to: &text) }
                separator = ", "
            }
        }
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
