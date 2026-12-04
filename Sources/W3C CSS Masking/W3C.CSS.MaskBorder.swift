public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum MaskBorder: Property {

        case config(Configuration)

        case global(Global)

        public init(
            _ source: Source,
            _ slice: Slice,
            _ width: Width? = nil,
            _ outset: Outset? = nil,
            _ repeat: Repeat? = nil,
            _ mode: Mode? = nil
        ) {
            self = .config(
                Configuration(
                    source: source,
                    slice: slice,
                    width: width,
                    outset: outset,
                    repeat: `repeat`,
                    mode: mode
                )
            )
        }

        public init(
            source: Source,
            slice: Slice,
            width: Width? = nil,
            repeat: Repeat? = nil,
            mode: Mode? = nil
        ) {
            self = .config(
                Configuration(
                    source: source,
                    slice: slice,
                    width: width,
                    repeat: `repeat`,
                    mode: mode
                )
            )
        }
    }
}

extension W3C.CSS.MaskBorder {
    public static let property: String = "mask-border"

    public struct Configuration: Sendable, Hashable, CustomStringConvertible {

        public let source: Source

        public let slice: Slice

        public let width: Width?

        public let outset: Outset?

        public let `repeat`: Repeat?

        public let mode: Mode?

        public init(
            source: Source,
            slice: Slice,
            width: Width? = nil,
            outset: Outset? = nil,
            repeat: Repeat? = nil,
            mode: Mode? = nil
        ) {
            self.source = source
            self.slice = slice
            self.width = width
            self.outset = outset
            self.repeat = `repeat`
            self.mode = mode
        }
    }

    public enum Source: Sendable, Hashable {

        case none

        case url(W3C.CSSOM.Url)

        case gradient(W3C.CSS.Gradient)
    }

    public struct Slice: Sendable, Hashable {

        public let top: SliceValue

        public let right: SliceValue?

        public let bottom: SliceValue?

        public let left: SliceValue?

        public let fill: Bool

        public init(_ value: SliceValue, fill: Bool = false) {
            self.top = value
            self.right = nil
            self.bottom = nil
            self.left = nil
            self.fill = fill
        }

        public init(
            _ top: SliceValue,
            _ right: SliceValue,
            _ bottom: SliceValue,
            _ left: SliceValue,
            fill: Bool = false
        ) {
            self.top = top
            self.right = right
            self.bottom = bottom
            self.left = left
            self.fill = fill
        }
    }

    public struct Width: Sendable, Hashable, W3C.CSS.LengthPercentageConvertible {

        public let top: WidthValue

        public let right: WidthValue?

        public let bottom: WidthValue?

        public let left: WidthValue?

        public init(_ value: WidthValue) {
            self.top = value
            self.right = nil
            self.bottom = nil
            self.left = nil
        }

        public init(
            _ top: WidthValue,
            _ right: WidthValue,
            _ bottom: WidthValue,
            _ left: WidthValue
        ) {
            self.top = top
            self.right = right
            self.bottom = bottom
            self.left = left
        }
    }

    public struct Outset: Sendable, Hashable, W3C.CSS.LengthConvertible {

        public let top: OutsetValue

        public let right: OutsetValue?

        public let bottom: OutsetValue?

        public let left: OutsetValue?

        public init(_ value: OutsetValue) {
            self.top = value
            self.right = nil
            self.bottom = nil
            self.left = nil
        }

        public init(
            _ top: OutsetValue,
            _ right: OutsetValue,
            _ bottom: OutsetValue,
            _ left: OutsetValue
        ) {
            self.top = top
            self.right = right
            self.bottom = bottom
            self.left = left
        }
    }

    public struct Repeat: Sendable, Hashable {

        public let horizontal: RepeatValue

        public let vertical: RepeatValue?

        public init(_ value: RepeatValue) {
            self.horizontal = value
            self.vertical = nil
        }

        public init(_ horizontal: RepeatValue, _ vertical: RepeatValue) {
            self.horizontal = horizontal
            self.vertical = vertical
        }
    }

    public typealias Mode = W3C.CSS.MaskBorderMode
}

extension W3C.CSS.MaskBorder.Configuration {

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

        if let mode {
            parts.append(modeDescription(mode))
        }

        return parts.joined(separator: " ")
    }

    private var sourceDescription: String {
        switch source {
        case .none:
            return "none"

        case .url(let url):
            return url.description

        case .gradient(let gradient):

            return gradient.description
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

    private func widthDescription(_ width: W3C.CSS.MaskBorder.Width) -> String {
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

    private func outsetDescription(_ outset: W3C.CSS.MaskBorder.Outset) -> String {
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

    private func repeatDescription(_ repeat: W3C.CSS.MaskBorder.Repeat) -> String {
        guard let vertical = `repeat`.vertical else {
            return repeatValueDescription(`repeat`.horizontal)
        }
        return
            "\(repeatValueDescription(`repeat`.horizontal)) \(repeatValueDescription(vertical))"
    }

    private func repeatValueDescription(_ value: W3C.CSS.MaskBorder.Repeat.RepeatValue) -> String {
        switch value {
        case .stretch: return "stretch"
        case .repeat: return "repeat"
        case .round: return "round"
        case .space: return "space"
        }
    }

    private func modeDescription(_ mode: W3C.CSS.MaskBorder.Mode) -> String {
        switch mode {
        case .alpha: return "alpha"
        case .luminance: return "luminance"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MaskBorder.Slice {

    public enum SliceValue: Sendable, Hashable, CustomStringConvertible {

        case number(W3C.CSS.Number)

        case percentage(W3C.CSS.Percentage)
    }

    public static func slice(_ value: Double) -> W3C.CSS.MaskBorder.Slice {
        return W3C.CSS.MaskBorder.Slice(.number(.init(value)))
    }

    public static func percentage(_ value: W3C.CSS.Percentage) -> W3C.CSS.MaskBorder.Slice {
        return W3C.CSS.MaskBorder.Slice(.percentage(value))
    }
}

extension W3C.CSS.MaskBorder.Slice.SliceValue {

    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .percentage(let percentage):
            return percentage.description
        }
    }
}

extension W3C.CSS.MaskBorder.Width {
    public static func lengthPercentage(
        _ value: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.MaskBorder.Width {
        .init(.lengthPercentage(value))
    }

    public enum WidthValue: Sendable, Hashable, CustomStringConvertible,
        W3C.CSS.LengthPercentageConvertible
    {

        case auto

        case number(W3C.CSS.Number)

        case lengthPercentage(W3C.CSS.LengthPercentage)
    }

    public static func number(_ number: W3C.CSS.Number) -> W3C.CSS.MaskBorder.Width {
        return W3C.CSS.MaskBorder.Width(.number(number))
    }

    public static let auto = W3C.CSS.MaskBorder.Width(.auto)
}

extension W3C.CSS.MaskBorder.Width.WidthValue {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .number(let number):
            return number.description

        case .lengthPercentage(let length):
            return length.description
        }
    }
}

extension W3C.CSS.MaskBorder.Outset {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.MaskBorder.Outset {
        .init(.length(length))
    }

    public enum OutsetValue: Sendable, Hashable, CustomStringConvertible, W3C.CSS.LengthConvertible {

        case number(W3C.CSS.Number)

        case length(W3C.CSS.Length)
    }

    public static func number(_ number: W3C.CSS.Number) -> W3C.CSS.MaskBorder.Outset {
        return W3C.CSS.MaskBorder.Outset(.number(number))
    }
}

extension W3C.CSS.MaskBorder.Outset.OutsetValue {

    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .length(let length):
            return length.description
        }
    }
}

extension W3C.CSS.MaskBorder.Repeat {

    public enum RepeatValue: Sendable, Hashable {

        case stretch

        case `repeat`

        case round

        case space
    }
}

extension W3C.CSS.MaskBorder: CustomStringConvertible {

    public var description: String {
        switch self {
        case .config(let config):
            return config.description

        case .global(let global):
            return global.description
        }
    }
}
