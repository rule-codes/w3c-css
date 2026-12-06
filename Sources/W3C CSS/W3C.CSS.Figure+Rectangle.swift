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
            "inset(\(top.formatted(Formatter.Number()))px \(right.formatted(Formatter.Number()))px \(bottom.formatted(Formatter.Number()))px \(left.formatted(Formatter.Number()))px)"
    }

    public var xywh: String? {
        guard value.width.underlying >= 0, value.height.underlying >= 0 else {
            return nil
        }
        return
            "xywh(\(value.llx.formatted(Formatter.Number()))px \(value.lly.formatted(Formatter.Number()))px \(value.width.formatted(Formatter.Number()))px \(value.height.formatted(Formatter.Number()))px)"
    }
}
