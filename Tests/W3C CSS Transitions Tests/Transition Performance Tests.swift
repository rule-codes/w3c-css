#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS_Easing
    import W3C_CSS_Shared
    import W3C_CSS_Transitions
    import W3C_CSS_Values

    #if os(macOS)
        import Apple_Darwin
        import Apple_Darwin_Memory
    #else
        import Linux_Kernel
        import Linux_Kernel_Memory_Standard
    #endif

    extension `Transition Tests` {
        /// The allocation calls of each named call, counted on the thread that runs it, past those of an empty body.
        /// A call runs once before it is counted, so a value made once per process is not in the count. The counts
        /// hold for optimized code, so the suite runs in a release build (`swift test -c release`) only.
        @Suite(.serialized)
        struct Performance {
            static func calls(_ body: () -> Void) -> UInt {
                body()
                let idle = count {}
                let counted = count(body)
                return counted > idle ? counted - idle : 0
            }

            /// The allocation calls `body` makes on the calling thread.
            static func count(_ body: () -> Void) -> UInt {
                #if os(macOS)
                    Apple_Darwin::Darwin.Memory.Allocation.Count.measure(body).calls.rawValue
                #else
                    Linux.Memory.Allocation.Count.measure(body).calls.rawValue
                #endif
            }

            static let behavior = W3C.CSS.TransitionBehavior.allowDiscrete
            static let one = W3C.CSS.TransitionProperty("opacity")
            static let three = W3C.CSS.TransitionProperty("opacity", "transform", "background-color")
            static let duration = W3C.CSS.TransitionDuration(.ms(150), .s(0.3))
            static let timing = W3C.CSS.TransitionTimingFunction(.ease, .cubicBezier(0.4, 0, 0.2, 1))
            static let fade = W3C.CSS.Transition.custom("opacity", duration: .ms(150))
            static let both = W3C.CSS.Transition.list(
                .custom("opacity", duration: .ms(150)),
                .custom("transform", duration: .s(0.3), timingFunction: .easeOut, delay: .ms(50))
            )

            /// Writes with `write` into a buffer the caller made room in once, and counts the allocations of the write.
            static func written(_ write: (inout [Byte]) -> Void) -> UInt {
                var buffer: [Byte] = []
                buffer.reserveCapacity(256)
                return calls {
                    buffer.removeAll(keepingCapacity: true)
                    write(&buffer)
                    Benchmark.consume(buffer)
                }
            }

            @Test
            func `writing into the caller's buffer makes no allocation`() {
                #expect(Self.written { W3C.CSS.TransitionBehavior.serialize(Self.behavior, into: &$0) } == 0)
                #expect(Self.written { W3C.CSS.Time.serialize(.ms(150), into: &$0) } == 0)
                #expect(Self.written { W3C.CSS.EasingFunction.serialize(.cubicBezier(0.4, 0, 0.2, 1), into: &$0) } == 0)
                #expect(Self.written { W3C.CSS.TransitionProperty.serialize(Self.three, into: &$0) } == 0)
                #expect(Self.written { W3C.CSS.TransitionDuration.serialize(Self.duration, into: &$0) } == 0)
                #expect(Self.written { W3C.CSS.TransitionTimingFunction.serialize(Self.timing, into: &$0) } == 0)
                #expect(Self.written { W3C.CSS.Transition.serialize(Self.fade, into: &$0) } == 0)
                #expect(Self.written { W3C.CSS.Transition.serialize(Self.both, into: &$0) } == 0)
                let declaration = Self.both.declaration
                #expect(Self.written { W3C.CSS.Declaration.serialize(declaration, into: &$0) } == 0)
            }

            /// A description is the string the caller asks for, written through one buffer of bytes: it makes the
            /// allocations of that buffer (as `bytes` does) and at most one more, the string.
            @Test
            func `a description makes its buffer and its string`() {
                func expectBufferAndString<Value: Binary.Serializable & CustomStringConvertible>(_ value: Value) {
                    let buffer = Self.calls { Benchmark.consume(value.bytes) }
                    #expect(Self.calls { Benchmark.consume(value.description) } <= buffer + 1)
                }
                expectBufferAndString(Self.behavior)
                expectBufferAndString(W3C.CSS.Time.ms(150))
                expectBufferAndString(Self.one)
                expectBufferAndString(Self.duration)
                expectBufferAndString(Self.timing)
                expectBufferAndString(Self.both)
            }

            @Test
            func `a keyword every property accepts is a literal`() {
                #expect(Self.calls { Benchmark.consume(W3C.CSS.Global.inherit.description) } == 0)
            }
        }
    }
#endif
