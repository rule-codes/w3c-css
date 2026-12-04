import Testing
import W3C_CSS_Color
import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Images

enum `Image Tests` {}

extension `Image Tests` {
    @Suite
    struct `Image - URL Initialization` {
        @Test(arguments: [
            ("image.jpg", #"url("image.jpg")"#),
            ("/images/banner.png", #"url("/images/banner.png")"#),
            ("https://example.com/photo.jpg", #"url("https://example.com/photo.jpg")"#),
        ])
        func `url images render correctly`(
            url: String,
            expected: String
        ) {
            let image = W3C.CSS.Image.url(W3C.CSSOM.Url(url))
            #expect(image.description == expected)
        }

        @Test func `url image handles quoted input`() {
            let imageWithQuotes = W3C.CSS.Image.url(#""path/to/image.jpg""#)
            #expect(imageWithQuotes.description == #"url("\"path/to/image.jpg\"")"#)
        }
    }
}

extension `Image Tests` {
    @Suite
    struct `Image - Linear Gradient` {
        @Test func `linear gradient without direction renders correctly`() {
            let linearGradient = W3C.CSS.Image.gradient(
                W3C.CSS.Gradient.linear(
                    direction: nil,
                    colorStops: [
                        W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.red)),
                        W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.blue)),
                    ]
                )
            )
            #expect(linearGradient.description == "linear-gradient(red, blue)")
        }

        @Test func `linear gradient factory method without direction`() {
            let linearGradient = W3C.CSS.Image.linearGradient([
                W3C.CSS.Color.named(.red),
                W3C.CSS.Color.named(.blue),
            ])
            #expect(linearGradient.description == "linear-gradient(red, blue)")
        }

        @Test func `linear gradient with side direction`() {
            let linearGradientWithSide = W3C.CSS.Image.linearGradient(
                to: .right,
                stops: [W3C.CSS.Color.named(.yellow), W3C.CSS.Color.named(.green)]
            )
            #expect(linearGradientWithSide.description == "linear-gradient(to right, yellow, green)")
        }

        @Test func `linear gradient with angle`() {
            let linearGradientWithAngle = W3C.CSS.Image.linearGradient(
                angle: W3C.CSS.Angle.deg(90),
                stops: [W3C.CSS.Color.named(.yellow), W3C.CSS.Color.named(.green)]
            )
            #expect(linearGradientWithAngle.description == "linear-gradient(90deg, yellow, green)")
        }
    }
}

extension `Image Tests` {
    @Suite
    struct `Image - Radial Gradient` {
        @Test func `radial gradient renders correctly`() {
            let radialOptions = W3C.CSS.Gradient.RadialOptions(shape: .circle)
            let radialGradient = W3C.CSS.Image.gradient(
                W3C.CSS.Gradient.radial(
                    options: radialOptions,
                    colorStops: [
                        W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.yellow)),
                        W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.green)),
                    ]
                )
            )
            #expect(radialGradient.description == "radial-gradient(circle, yellow, green)")
        }

        @Test func `radial gradient factory method`() {
            let radialGradient = W3C.CSS.Image.radialGradient([
                W3C.CSS.Color.named(.orange),
                W3C.CSS.Color.named(.purple),
            ])
            #expect(radialGradient.description == "radial-gradient(orange, purple)")
        }
    }
}

extension `Image Tests` {
    @Suite
    struct `Image - Conic Gradient` {
        @Test func `conic gradient factory method`() {
            let conicGradient = W3C.CSS.Image.conicGradient(
                from: W3C.CSS.Angle.deg(45),
                stops: [W3C.CSS.Color.named(.red), W3C.CSS.Color.named(.yellow), W3C.CSS.Color.named(.blue)]
            )
            #expect(conicGradient.description == "conic-gradient(from 45deg, red, yellow, blue)")
        }
    }
}

extension `Image Tests` {
    @Suite
    struct `Image - Element Reference` {
        @Test(arguments: [
            ("header", "element(#header)"),
            ("logo", "element(#logo)"),
            ("nav", "element(#nav)"),
        ])
        func `element images render correctly`(
            id: String,
            expected: String
        ) {
            let element = W3C.CSS.Image.element(id: id)
            #expect(element.description == expected)
        }
    }
}

extension `Image Tests` {
    @Suite
    struct `Image - Cross Fade` {
        @Test func `cross fade with URL images`() {
            let crossFade = W3C.CSS.Image.crossFade(
                percentage: W3C.CSS.Percentage(40),
                from: .url("old.jpg"),
                to: .url("new.jpg")
            )
            #expect(crossFade.description == #"cross-fade(40% url("old.jpg"), url("new.jpg"))"#)
        }

        @Test func `cross fade with gradient`() {
            let linearGradient = W3C.CSS.Gradient.linear(
                direction: nil,
                colorStops: [
                    W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.red)),
                    W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.blue)),
                ]
            )

            let crossFadeWithGradient = W3C.CSS.Image.crossFade(
                percentage: W3C.CSS.Percentage(75),
                from: .url("image.jpg"),
                to: .gradient(linearGradient)
            )
            #expect(
                crossFadeWithGradient.description
                    == #"cross-fade(75% url("image.jpg"), linear-gradient(red, blue))"#
            )
        }
    }
}

extension `Image Tests` {
    @Suite
    struct `Image - Image Set` {
        @Test func `image set with two items`() {
            let imageSet = W3C.CSS.Image.imageSet(images: [
                W3C.CSS.ImageSetItem(url: "image.png", resolution: "1x"),
                W3C.CSS.ImageSetItem(url: "image-2x.png", resolution: "2x"),
            ])
            #expect(imageSet.description == #"image-set(url("image.png") 1x, url("image-2x.png") 2x)"#)
        }

        @Test func `image set with multiple items`() {
            let imageSetWithManyItems = W3C.CSS.Image.imageSet(images: [
                W3C.CSS.ImageSetItem(url: "small.jpg", resolution: "1x"),
                W3C.CSS.ImageSetItem(url: "medium.jpg", resolution: "2x"),
                W3C.CSS.ImageSetItem(url: "large.jpg", resolution: "3x"),
            ])
            #expect(
                imageSetWithManyItems.description
                    == #"image-set(url("small.jpg") 1x, url("medium.jpg") 2x, url("large.jpg") 3x)"#
            )
        }

        @Test func `image set factory method`() {
            let imageSet = W3C.CSS.Image.imageSet([
                (url: "image.png", resolution: "1x"),
                (url: "image-2x.png", resolution: "2x"),
            ])
            #expect(imageSet.description == #"image-set(url("image.png") 1x, url("image-2x.png") 2x)"#)
        }
    }
}

extension `Image Tests` {
    @Suite
    struct `Image - Paint Worklet` {
        @Test func `paint without arguments`() {
            let paint = W3C.CSS.Image.paint(name: "myPaintWorklet")
            #expect(paint.description == "paint(myPaintWorklet)")
        }

        @Test func `paint with arguments`() {
            let paintWithArgs = W3C.CSS.Image.paint(name: "checkerboard", arguments: ["green", "10px"])
            #expect(paintWithArgs.description == "paint(checkerboard, green, 10px)")
        }

        @Test func `paint factory method`() {
            let paint = W3C.CSS.Image.paint("checkboard", arguments: ["black", "white", "10px"])
            #expect(paint.description == "paint(checkboard, black, white, 10px)")
        }
    }
}

extension `Image Tests` {
    @Suite
    struct `Image - None Value` {
        @Test func `none image renders correctly`() {
            let none = W3C.CSS.Image.none
            #expect(none.description == "none")
        }
    }
}

extension `Image Tests` {
    @Suite
    struct `Image - Hashable Conformance` {
        @Test func `equal URL images are equal`() {
            #expect(W3C.CSS.Image.url("image.jpg") == W3C.CSS.Image.url("image.jpg"))
        }

        @Test func `different URL images are not equal`() {
            #expect(W3C.CSS.Image.url("image1.jpg") != W3C.CSS.Image.url("image2.jpg"))
        }

        @Test func `equal gradients are equal`() {
            let gradient1 = W3C.CSS.Gradient.linear(
                direction: nil,
                colorStops: [
                    W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.red)),
                    W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.blue)),
                ]
            )
            let gradient2 = W3C.CSS.Gradient.linear(
                direction: nil,
                colorStops: [
                    W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.red)),
                    W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.blue)),
                ]
            )
            #expect(W3C.CSS.Image.gradient(gradient1) == W3C.CSS.Image.gradient(gradient2))
        }

        @Test func `different gradients are not equal`() {
            let gradient1 = W3C.CSS.Gradient.linear(
                direction: nil,
                colorStops: [
                    W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.red)),
                    W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.blue)),
                ]
            )
            let gradient2 = W3C.CSS.Gradient.linear(
                direction: .angle(.deg(45)),
                colorStops: [
                    W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.red)),
                    W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.blue)),
                ]
            )
            #expect(W3C.CSS.Image.gradient(gradient1) != W3C.CSS.Image.gradient(gradient2))
        }

        @Test func `equal paint worklets are equal`() {
            #expect(W3C.CSS.Image.paint(name: "worklet1") == W3C.CSS.Image.paint(name: "worklet1"))
        }

        @Test func `different paint worklets are not equal`() {
            #expect(W3C.CSS.Image.paint(name: "worklet1") != W3C.CSS.Image.paint(name: "worklet2"))
        }

        @Test func `different types are not equal`() {
            #expect(W3C.CSS.Image.url("image.jpg") != W3C.CSS.Image.none)
            let gradient = W3C.CSS.Gradient.linear(
                direction: nil,
                colorStops: [
                    W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.red)),
                    W3C.CSS.Gradient.ColorStop(W3C.CSS.Color.named(.blue)),
                ]
            )
            #expect(W3C.CSS.Image.gradient(gradient) != W3C.CSS.Image.url("gradient.png"))
        }

        @Test func `none values are equal`() {
            #expect(W3C.CSS.Image.none == W3C.CSS.Image.none)
        }
    }
}

extension `Image Tests` {
    @Suite
    struct `Image - CSS Property Usage` {
        @Test func `image renders correctly in background-image property`() {
            let backgroundImage = "background-image: \(W3C.CSS.Image.url("banner.jpg"))"
            #expect(backgroundImage == #"background-image: url("banner.jpg")"#)
        }

        @Test func `image renders correctly in border-image property`() {
            let borderImage =
                "border-image: \(W3C.CSS.Image.linearGradient([W3C.CSS.Color.named(.red), W3C.CSS.Color.named(.blue)]))"
            #expect(borderImage == "border-image: linear-gradient(red, blue)")
        }

        @Test func `image renders correctly in list-style-image property`() {
            let listStyleImage = "list-style-image: \(W3C.CSS.Image.url("bullet.png"))"
            #expect(listStyleImage == #"list-style-image: url("bullet.png")"#)
        }
    }
}

extension `Image Tests` {
    @Suite
    struct `Image - Edge Cases` {
        @Test func `empty URL string`() {
            let image = W3C.CSS.Image.url("")
            #expect(image.description == #"url("")"#)
        }

        @Test func `URL with special characters`() {
            let image = W3C.CSS.Image.url("path/to/image with spaces.jpg")
            #expect(image.description == #"url("path/to/image with spaces.jpg")"#)
        }

        @Test func `paint worklet with no arguments array`() {
            let paint = W3C.CSS.Image.paint(name: "simple")
            #expect(paint.description == "paint(simple)")
        }

        @Test func `paint worklet with empty arguments array`() {
            let paint = W3C.CSS.Image.paint(name: "simple", arguments: [])
            #expect(paint.description == "paint(simple)")
        }

        @Test func `cross fade with 0 percent`() {
            let crossFade = W3C.CSS.Image.crossFade(
                percentage: W3C.CSS.Percentage(0),
                from: .url("old.jpg"),
                to: .url("new.jpg")
            )
            #expect(crossFade.description == #"cross-fade(0% url("old.jpg"), url("new.jpg"))"#)
        }

        @Test func `cross fade with 100 percent`() {
            let crossFade = W3C.CSS.Image.crossFade(
                percentage: W3C.CSS.Percentage(100),
                from: .url("old.jpg"),
                to: .url("new.jpg")
            )
            #expect(crossFade.description == #"cross-fade(100% url("old.jpg"), url("new.jpg"))"#)
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `Image - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `URL image creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.Image.url(W3C.CSSOM.Url("image\(i).jpg"))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `gradient image creation 10K times`() {
            for _ in 0..<10_000 {
                _ = W3C.CSS.Image.linearGradient([
                    W3C.CSS.Color.named(.red),
                    W3C.CSS.Color.named(.blue),
                ])
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `image comparison 100K times`() {
            let image1 = W3C.CSS.Image.url(W3C.CSSOM.Url("test.jpg"))
            (0..<100_000).forEach { i in
                _ = image1 == W3C.CSS.Image.url(W3C.CSSOM.Url("test\(i % 10).jpg"))
            }
        }
    }
}
