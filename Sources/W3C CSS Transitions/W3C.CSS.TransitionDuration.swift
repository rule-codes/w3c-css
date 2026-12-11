public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TransitionDuration: Property {

        case time(Time)

        case list([Time])

        case global(Global)

        public init(_ time: Time) {
            self = .time(time)
        }

        public init(_ times: [Time]) {
            self =
                if times.isEmpty {
                    .time(.zero)
                } else if times.count == 1 {
                    .time(times[0])
                } else {
                    .list(times)
                }
        }

        public init(_ times: Time...) {
            self.init(times)
        }
    }
}

extension W3C.CSS.TransitionDuration {
    public static let property: String = "transition-duration"

    public var description: String { String(self) }

    public static func seconds(_ value: Double) -> W3C.CSS.TransitionDuration {
        .time(.s(value))
    }

    public static func milliseconds(_ value: Double) -> W3C.CSS.TransitionDuration {
        .time(.ms(value))
    }

    public static let zero = W3C.CSS.TransitionDuration(.zero)
}

extension W3C.CSS.TransitionDuration: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ value: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        switch value {
        case .time(let time): W3C.CSS.Time.serialize(time, into: &buffer)
        case .list(let times): W3C.CSS.Serialization.append(times, separator: ", ", into: &buffer)
        case .global(let global): W3C.CSS.Global.serialize(global, into: &buffer)
        }
    }
}

extension W3C.CSS.TransitionDuration: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .time(W3C.CSS.Time(integerLiteral: value))
    }

    public init(floatLiteral value: Double) {
        self = .time(W3C.CSS.Time(floatLiteral: value))
    }
}
