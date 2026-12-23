#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Testing
    import W3C_CSS
    import W3C_CSS_Paged
    import W3C_CSS_Syntax
    import W3C_CSS_Values

    private enum Sample {
        static let page: W3C.CSS.Page = W3C.CSS.Page.all
        static let size: W3C.CSS.Page.Size = W3C.CSS.Page.Size.a3
        static let orientation: W3C.CSS.Page.Size.Orientation = W3C.CSS.Page.Size.Orientation.portrait
        static let lengthPercentage: W3C.CSS.LengthPercentage = W3C.CSS.LengthPercentage.auto
        static let pageOrientation: W3C.CSS.Page.Orientation = W3C.CSS.Page.Orientation.upright
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Page allocates what its result holds`() {
            Self.record("W3C.CSS.Page.size(_:)", expected: 1) { Benchmark.consume(Sample.page.size(Sample.size)) }
            Self.record("W3C.CSS.Page.size(_:_:)", expected: 1) { Benchmark.consume(Sample.page.size(Sample.size, Sample.orientation)) }
            Self.record("W3C.CSS.Page.margin(_:)", expected: 1) { Benchmark.consume(Sample.page.margin(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.Page.margin(top:right:bottom:left:)", expected: 2) {
                Benchmark.consume(Sample.page.margin(top: Sample.lengthPercentage, right: Sample.lengthPercentage, bottom: Sample.lengthPercentage, left: Sample.lengthPercentage))
            }
            Self.record("W3C.CSS.Page.marginTop(_:)", expected: 1) { Benchmark.consume(Sample.page.marginTop(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.Page.marginRight(_:)", expected: 1) { Benchmark.consume(Sample.page.marginRight(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.Page.marginBottom(_:)", expected: 1) { Benchmark.consume(Sample.page.marginBottom(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.Page.marginLeft(_:)", expected: 1) { Benchmark.consume(Sample.page.marginLeft(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.Page.pageOrientation(_:)", expected: 1) { Benchmark.consume(Sample.page.pageOrientation(Sample.pageOrientation)) }
        }
    }
#endif
