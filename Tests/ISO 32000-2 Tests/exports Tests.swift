import ISO_32000_2_Syntax
import ISO_32000_2_Terms_and_definitions
import Testing

@Suite
struct `exports Tests` {

    @Test
    func `a type of chapter 7 is read at its title path through this module`() {
        let name = ISO.`32000`.`2`.COS.Name.cropBox

        #expect(name.rawValue == "CropBox")
    }
}
