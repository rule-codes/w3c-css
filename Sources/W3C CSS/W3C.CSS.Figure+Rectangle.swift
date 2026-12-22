import Formatter
public import Geometry

extension W3C.CSS.Figure where Value == Geometry<Double, W3C.CSS.Space>.Rectangle {
    public func inset(referenceWidth: Double, referenceHeight: Double) -> String? {
        guard value.width.underlying >= 0, value.height.underlying >= 0 else {
            return nil
        }

        let top = value.lly.underlying
        let left = value.llx.underlying
        let bottom = referenceHeight - (value.lly.underlying + value.height.underlying)
        let right = referenceWidth - (value.llx.underlying + value.width.underlying)

        return
            W3C.CSS.Serialization.function("inset") { text in
                text += top.formatted(Formatter.Number())
                text += "px "
                text += right.formatted(Formatter.Number())
                text += "px "
                text += bottom.formatted(Formatter.Number())
                text += "px "
                text += left.formatted(Formatter.Number())
                text += "px"
            }
    }

    public var xywh: String? {
        guard value.width.underlying >= 0, value.height.underlying >= 0 else {
            return nil
        }
        return
            W3C.CSS.Serialization.function("xywh") { text in
                text += value.llx.formatted(Formatter.Number())
                text += "px "
                text += value.lly.formatted(Formatter.Number())
                text += "px "
                text += value.width.formatted(Formatter.Number())
                text += "px "
                text += value.height.formatted(Formatter.Number())
                text += "px"
            }
    }
}
