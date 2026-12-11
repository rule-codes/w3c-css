public import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Values

extension W3C.CSS.MaskBorder {
    // UNFROZEN: a record of parts; later CSS levels add parts
    public struct Configuration: Sendable, Hashable, CustomStringConvertible {

        public let source: Source

        public let slice: Slice

        public let width: Width?

        public let outset: Outset?

        public let `repeat`: Repeat?

        public let mode: W3C.CSS.MaskBorderMode?

        public init(
            source: Source,
            slice: Slice,
            width: Width? = nil,
            outset: Outset? = nil,
            repeat: Repeat? = nil,
            mode: W3C.CSS.MaskBorderMode? = nil
        ) {
            self.source = source
            self.slice = slice
            self.width = width
            self.outset = outset
            self.repeat = `repeat`
            self.mode = mode
        }
    }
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

    private func repeatValueDescription(_ value: W3C.CSS.MaskBorder.Repeat.Value) -> String {
        switch value {
        case .stretch: return "stretch"
        case .repeat: return "repeat"
        case .round: return "round"
        case .space: return "space"
        }
    }

    private func modeDescription(_ mode: W3C.CSS.MaskBorderMode) -> String {
        switch mode {
        case .alpha: return "alpha"
        case .luminance: return "luminance"

        case .global(let global):
            return global.description
        }
    }
}
