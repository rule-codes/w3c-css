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
        var text = ""

        W3C.CSS.Serialization.append(sourceDescription, to: &text)

        W3C.CSS.Serialization.append(sliceDescription, to: &text)

        if let width {
            let widthPart = " / \(widthDescription(width))"

            if let outset {
                W3C.CSS.Serialization.append(widthPart + " / \(outsetDescription(outset))", to: &text)
            } else {
                W3C.CSS.Serialization.append(widthPart, to: &text)
            }
        } else if let outset {
            W3C.CSS.Serialization.append(" / / \(outsetDescription(outset))", to: &text)
        }

        if let `repeat` {
            W3C.CSS.Serialization.append(repeatDescription(`repeat`), to: &text)
        }

        if let mode {
            W3C.CSS.Serialization.append(modeDescription(mode), to: &text)
        }

        return text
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
        var text = slice.top.description

        if let right = slice.right {
            W3C.CSS.Serialization.append(right.description, to: &text)

            if let bottom = slice.bottom {
                W3C.CSS.Serialization.append(bottom.description, to: &text)

                if let left = slice.left {
                    W3C.CSS.Serialization.append(left.description, to: &text)
                }
            }
        }

        if slice.fill { text += " fill" }
        return text
    }

    private func widthDescription(_ width: W3C.CSS.MaskBorder.Width) -> String {
        var text = width.top.description

        if let right = width.right {
            W3C.CSS.Serialization.append(right.description, to: &text)

            if let bottom = width.bottom {
                W3C.CSS.Serialization.append(bottom.description, to: &text)

                if let left = width.left {
                    W3C.CSS.Serialization.append(left.description, to: &text)
                }
            }
        }

        return text
    }

    private func outsetDescription(_ outset: W3C.CSS.MaskBorder.Outset) -> String {
        var text = outset.top.description

        if let right = outset.right {
            W3C.CSS.Serialization.append(right.description, to: &text)

            if let bottom = outset.bottom {
                W3C.CSS.Serialization.append(bottom.description, to: &text)

                if let left = outset.left {
                    W3C.CSS.Serialization.append(left.description, to: &text)
                }
            }
        }

        return text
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
