#if IEC61966
    import IEC
    import IEC_61966
    import IEC_61966_2_1
    import Testing
    import W3C_CSS
    import W3C_CSS_IEC_61966
    import W3C_CSS_Values

    @Suite struct `NamedColor+sRGB Tests` {
        @Test func `a named color has the sRGB channels of its CSS table entry`() {
            #expect(W3C.CSS.NamedColor.rebeccapurple.sRGB == IEC.`61966`.`2`.`1`.SRGB(r255: 102, g255: 51, b255: 153))
            #expect(W3C.CSS.NamedColor.tomato.sRGB == IEC.`61966`.`2`.`1`.SRGB(r255: 255, g255: 99, b255: 71))
        }

        @Test func `a keyword that names no fixed color has none`() {
            #expect(W3C.CSS.NamedColor.transparent.sRGB == nil)
            #expect(W3C.CSS.NamedColor.currentColor.sRGB == nil)
        }
    }
#endif
