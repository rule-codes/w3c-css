public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextDecoration: Property {

        case none

        case decoration(TextDecorationValue)

        case line(
            TextDecorationLine,
            style: TextDecorationStyle? = nil,
            color: Color? = nil,
            thickness: LengthPercentage? = nil
        )

        case lines(
            [TextDecorationLine],
            style: TextDecorationStyle? = nil,
            color: Color? = nil,
            thickness: LengthPercentage? = nil
        )

        case global(Global)
    }
}

extension W3C.CSS.TextDecoration {
    public static let property: String = "text-decoration"
}

extension W3C.CSS.TextDecoration: CustomStringConvertible {
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .decoration(let value):
            return value.description

        case .line(let line, let style, let color, let thickness):
            return W3C.CSS.TextDecorationValue.text(CollectionOfOne(line), style: style, color: color, thickness: thickness)

        case .lines(let lines, let style, let color, let thickness):
            return W3C.CSS.TextDecorationValue.text(lines, style: style, color: color, thickness: thickness)

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TextDecorationValue {
    public var description: String {
        Self.text(lines, style: style, color: color, thickness: thickness)
    }

    static func text(
        _ lines: some Swift.Sequence<W3C.CSS.TextDecorationLine>,
        style: W3C.CSS.TextDecorationStyle?,
        color: W3C.CSS.Color?,
        thickness: W3C.CSS.LengthPercentage?
    ) -> String {
        var text = style?.description ?? ""
        W3C.CSS.Serialization.append(W3C.CSS.Serialization.joined(lines, separator: " "), to: &text)
        if let color {
            W3C.CSS.Serialization.append(color.description, to: &text)
        }
        if let thickness {
            W3C.CSS.Serialization.append(thickness.description, to: &text)
        }
        return text
    }
}

extension W3C.CSS.TextDecoration {

    public static func underline(
        style: W3C.CSS.TextDecorationStyle? = nil,
        color: W3C.CSS.Color? = nil,
        thickness: W3C.CSS.LengthPercentage? = nil
    ) -> Self {
        .line(.value(.underline), style: style, color: color, thickness: thickness)
    }

    public static func overline(
        style: W3C.CSS.TextDecorationStyle? = nil,
        color: W3C.CSS.Color? = nil,
        thickness: W3C.CSS.LengthPercentage? = nil
    ) -> Self {
        .line(.value(.overline), style: style, color: color, thickness: thickness)
    }

    public static func lineThrough(
        style: W3C.CSS.TextDecorationStyle? = nil,
        color: W3C.CSS.Color? = nil,
        thickness: W3C.CSS.LengthPercentage? = nil
    ) -> Self {
        .line(.value(.lineThrough), style: style, color: color, thickness: thickness)
    }

    public static func blink(
        style: W3C.CSS.TextDecorationStyle? = nil,
        color: W3C.CSS.Color? = nil,
        thickness: W3C.CSS.LengthPercentage? = nil
    ) -> Self {
        .line(.value(.blink), style: style, color: color, thickness: thickness)
    }

    public static func spellingError(
        style: W3C.CSS.TextDecorationStyle? = nil,
        color: W3C.CSS.Color? = nil,
        thickness: W3C.CSS.LengthPercentage? = nil
    ) -> Self {
        .line(.value(.spellingError), style: style, color: color, thickness: thickness)
    }

    public static func grammarError(
        style: W3C.CSS.TextDecorationStyle? = nil,
        color: W3C.CSS.Color? = nil,
        thickness: W3C.CSS.LengthPercentage? = nil
    ) -> Self {
        .line(.value(.grammarError), style: style, color: color, thickness: thickness)
    }

    public static let underline: Self = .underline()
    public static let overline: Self = .overline()
    public static let lineThrough: Self = .lineThrough()
    public static let blink: Self = .blink()
    public static let spellingError: Self = .spellingError()
    public static let grammarError: Self = .grammarError()
}
