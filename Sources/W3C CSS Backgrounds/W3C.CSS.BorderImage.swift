public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum BorderImage: Property {

        case config(Configuration)

        case global(Global)

        public init(
            _ source: Source,
            _ slice: Slice,
            _ width: Width? = nil,
            _ outset: Outset? = nil,
            _ repeat: Repeat? = nil
        ) {
            self = .config(
                Configuration(
                    source: source,
                    slice: slice,
                    width: width,
                    outset: outset,
                    repeat: `repeat`
                )
            )
        }

        public init(
            source: Source,
            slice: Slice,
            width: Width? = nil,
            repeat: Repeat? = nil
        ) {
            self = .config(
                Configuration(
                    source: source,
                    slice: slice,
                    width: width,
                    repeat: `repeat`
                )
            )
        }
    }
}

extension W3C.CSS.BorderImage {
    public static let property: String = "border-image"
}

extension W3C.CSS.BorderImage.Configuration {

    public var description: String {
        var parts: [String] = []

        parts.append(sourceDescription)

        parts.append(sliceDescription)

        if let width {
            let widthPart = " / \(widthDescription(width))"

            if let outset {
                parts.append(widthPart + " / \(outsetDescription(outset))")
            } else {
                parts.append(widthPart)
            }
        } else if let outset {
            parts.append(" / / \(outsetDescription(outset))")
        }

        if let `repeat` {
            parts.append(repeatDescription(`repeat`))
        }

        return parts.joined(separator: " ")
    }

    private var sourceDescription: String {
        switch source {
        case .none:
            return "none"

        case .url(let url):
            return url.description

        case .linearGradient(let colors, let angle):
            let angleStr = angle.map { "\($0), " } ?? ""
            let colorsStr = colors.joined(separator: ", ")
            return "linear-gradient(\(angleStr)\(colorsStr))"

        case .radialGradient(let colors, let position):
            let positionStr = position.map { "\($0), " } ?? ""
            let colorsStr = colors.joined(separator: ", ")
            return "radial-gradient(\(positionStr)\(colorsStr))"

        case .repeatingLinearGradient(let colors, let angle):
            let angleStr = angle.map { "\($0), " } ?? ""
            let colorsStr = colors.joined(separator: ", ")
            return "repeating-linear-gradient(\(angleStr)\(colorsStr))"

        case .repeatingRadialGradient(let colors, let position):
            let positionStr = position.map { "\($0), " } ?? ""
            let colorsStr = colors.joined(separator: ", ")
            return "repeating-radial-gradient(\(positionStr)\(colorsStr))"
        }
    }

    private var sliceDescription: String {
        var sliceValues: [String] = [slice.top.description]

        if let right = slice.right {
            sliceValues.append(right.description)

            if let bottom = slice.bottom {
                sliceValues.append(bottom.description)

                if let left = slice.left {
                    sliceValues.append(left.description)
                }
            }
        }

        let sliceStr = sliceValues.joined(separator: " ")
        return slice.fill ? "\(sliceStr) fill" : sliceStr
    }

    private func widthDescription(_ width: W3C.CSS.BorderImage.Width) -> String {
        var widthValues: [String] = [width.top.description]

        if let right = width.right {
            widthValues.append(right.description)

            if let bottom = width.bottom {
                widthValues.append(bottom.description)

                if let left = width.left {
                    widthValues.append(left.description)
                }
            }
        }

        return widthValues.joined(separator: " ")
    }

    private func outsetDescription(_ outset: W3C.CSS.BorderImage.Outset) -> String {
        var outsetValues: [String] = [outset.top.description]

        if let right = outset.right {
            outsetValues.append(right.description)

            if let bottom = outset.bottom {
                outsetValues.append(bottom.description)

                if let left = outset.left {
                    outsetValues.append(left.description)
                }
            }
        }

        return outsetValues.joined(separator: " ")
    }

    private func repeatDescription(_ repeat: W3C.CSS.BorderImage.Repeat) -> String {
        guard let vertical = `repeat`.vertical else {
            return repeatValueDescription(`repeat`.horizontal)
        }
        return
            "\(repeatValueDescription(`repeat`.horizontal)) \(repeatValueDescription(vertical))"
    }

    private func repeatValueDescription(_ value: W3C.CSS.BorderImage.Repeat.RepeatValue) -> String {
        switch value {
        case .stretch: return "stretch"
        case .repeat: return "repeat"
        case .round: return "round"
        case .space: return "space"
        }
    }
}

extension W3C.CSS.BorderImage.Slice.SliceValue {

    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .percentage(let percentage):
            return percentage.description
        }
    }
}

extension W3C.CSS.BorderImage.Slice {

    public static func slice(_ value: W3C.CSS.Number) -> W3C.CSS.BorderImage.Slice {
        return W3C.CSS.BorderImage.Slice(.number(value))
    }

    public static func percentage(_ value: W3C.CSS.Percentage) -> W3C.CSS.BorderImage.Slice {
        return W3C.CSS.BorderImage.Slice(.percentage(value))
    }
}

extension W3C.CSS.BorderImage.Width.WidthValue {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .number(let number):
            return number.description

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description
        }
    }
}

extension W3C.CSS.BorderImage.Width {

    public static func number(_ number: W3C.CSS.Number) -> W3C.CSS.BorderImage.Width {
        return W3C.CSS.BorderImage.Width(.number(number))
    }

    public static let auto = W3C.CSS.BorderImage.Width(.auto)
}

extension W3C.CSS.BorderImage.Outset.OutsetValue {

    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .length(let length):
            return length.description
        }
    }
}

extension W3C.CSS.BorderImage.Outset {

    public static func number(_ number: W3C.CSS.Number) -> W3C.CSS.BorderImage.Outset {
        return W3C.CSS.BorderImage.Outset(.number(number))
    }
}

extension W3C.CSS.BorderImage.Outset: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.BorderImage.Outset {
        W3C.CSS.BorderImage.Outset(.length(length))
    }
}

extension W3C.CSS.BorderImage.Width: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.BorderImage.Width {
        W3C.CSS.BorderImage.Width(.length(length))
    }
}

extension W3C.CSS.BorderImage: CustomStringConvertible {

    public var description: String {
        switch self {
        case .config(let config):
            return config.description

        case .global(let global):
            return global.description
        }
    }
}
