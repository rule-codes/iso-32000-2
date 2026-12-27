import ISO
import ISO_32000_2
import ISO_32000_2_Graphics
import Testing

@Suite
struct `ISO.32000.2.Color Tests` {

    @Test
    func `three hex digits expand each nibble`() {
        #expect(ISO.`32000`.`2`.Color(hex: "#F00") == .rgb(r: 1, g: 0, b: 0))
    }

    @Test
    func `six hex digits read each byte`() {
        #expect(ISO.`32000`.`2`.Color(hex: "00FF00") == .rgb(r: 0, g: 1, b: 0))
    }

    @Test(arguments: ["", "#", "12", "1234", "12345", "1234567", "#12345678901234567890", "GGG"])
    func `other lengths and non-hex digits are rejected`(_ hex: String) {
        #expect(ISO.`32000`.`2`.Color(hex: hex) == nil)
    }

    @Test
    func `hex digits of both cases read alike, from the first to the last of each range`() {
        #expect(ISO.`32000`.`2`.Color(hex: "09afAF") == .rgb(r: 9.0 / 255, g: 175.0 / 255, b: 175.0 / 255))
        #expect(ISO.`32000`.`2`.Color(hex: "a0F") == .rgb(r: 10.0 / 15, g: 0, b: 1))
    }

    @Test(arguments: ["/00", ":00", "@00", "G00", "`00", "g00", "+ff", "0x0", "\u{E9}0"])
    func `the characters beside the digits are rejected`(_ hex: String) {
        #expect(ISO.`32000`.`2`.Color(hex: hex) == nil)
    }
}
