import Byte
import Geometry
import ISO
import ISO_32000_2
import ISO_32000_2_Graphics
import ISO_32000_2_Terms_and_definitions
import ISO_32000_2_Text
import Testing

@Suite
struct `ISO.32000.2.NonAffine Tests` {

    typealias Transform = ISO.`32000`.`2`.Transform<ISO.`32000`.`2`.Space>
    typealias NonAffine = ISO.`32000`.`2`.NonAffine

    static let projective: [Transform] = [
        Transform(rows: [[1, 0, 0], [0, 1, 0], [1, 0, 1]]),
        Transform(rows: [[1, 0, 0], [0, 1, 0], [0, 1, 1]]),
        Transform(rows: [[1, 0, 0], [0, 1, 0], [0, 0, 2]]),
    ]

    @Test
    func `A matrix whose last row is not 0 0 1 is refused and changes nothing`() {
        for matrix in Self.projective {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack<ISO.`32000`.`2`.GraphicsState>(initial: .init())
            #expect(throws: NonAffine()) { try stack.concatenate(matrix) }
            #expect(stack.current.ctm == .identity)

            let stream = ISO.`32000`.`2`.Content.Stream { builder in
                #expect(throws: NonAffine()) { try builder.transform(matrix) }
                #expect(throws: NonAffine()) { try builder.setTextMatrix(matrix) }
            }
            #expect(stream.data.isEmpty)
        }
    }

    @Test
    func `An affine matrix writes a b c d e f by column`() throws {
        let matrix = Transform(rows: [[1, 3, 5], [2, 4, 6], [0, 0, 1]])
        let stream = try ISO.`32000`.`2`.Content.Stream { builder throws(NonAffine) in
            try builder.transform(matrix)
            try builder.setTextMatrix(matrix)
        }
        #expect(String(decoding: stream.data, as: UTF8.self) == "1 2 3 4 5 6 cm\n1 2 3 4 5 6 Tm")
    }
}
