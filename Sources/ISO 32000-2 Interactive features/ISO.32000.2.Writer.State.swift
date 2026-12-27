import Byte
import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import IETF_RFC_3986
import IETF_RFC_4648
import IETF_RFC_5646
import ISO
import ISO_32000_2
import ISO_32000_2_Syntax
import ISO_32000_2_Terms_and_definitions
import ISO_32000_2_Text
import Ordinal
import Ownership
import Standard_Library_Extensions

extension ISO.`32000`.`2`.Writer {

    struct State {
        let origin: Int
        var objectCount: Int = 0
        var offsets: [Int: Int] = [:]
    }
}

extension ISO.`32000`.`2`.Writer.State {

    mutating func nextReference() -> ISO.`32000`.`2`.COS.IndirectReference {
        objectCount += 1
        return ISO.`32000`.`2`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: objectCount)))
    }

    func offset(of position: Int) -> Int {
        position - origin
    }
}
