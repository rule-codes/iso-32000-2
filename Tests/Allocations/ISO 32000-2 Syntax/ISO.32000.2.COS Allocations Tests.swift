import ISO
import ISO_32000_2

#if (os(macOS) || os(Linux)) && !DEBUG
    import ASCII
    import Benchmark
    import Binary
    import Byte
    import Formatter
    import IEEE_754
    import ISO_32000_2_Terms_and_definitions
    import ISO_32000_2_Syntax
    import ISO_32000_2_Character_sets_and_encodings
    import Ordinal
    import Standard_Library_Extensions
    import Synchronization
    import Testing

    private enum Spelling: String {
        case a = "A"
    }

    extension Allocations {
        @Test
        func `a COS object serializes itself into a buffer with room`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(64)
            Self.record("ISO.`32000`.`2`.COS.Object.serialize(_:into:)", expected: 0) {
                ISO.`32000`.`2`.COS.Object.serialize(.null, into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `an object serializes into a buffer with room`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(64)
            Self.record("ISO.`32000`.`2`.COS.serialize(_:into:)", expected: 0) {
                ISO.`32000`.`2`.COS.serialize(.null, into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a dictionary serializes into a buffer with room`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(64)
            Self.record("ISO.`32000`.`2`.COS.Dictionary.serialize(_:into:)", expected: 0) {
                ISO.`32000`.`2`.COS.Dictionary.serialize(ISO.`32000`.`2`.COS.Dictionary(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a dictionary keeps its entries`() {
            Self.record("ISO.`32000`.`2`.COS.Dictionary.init(dictionaryLiteral:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.COS.Dictionary(dictionaryLiteral: (.f1, .null)))
            }
        }

        @Test
        func `a real formats through one buffer`() {
            Self.record("ISO.`32000`.`2`.Syntax.Objects.NumericObjects.RealFormatStyle.format(_:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.Syntax.Objects.NumericObjects.RealFormatStyle().format(1.5))
            }
        }

        @Test
        func `a string value keeps its bytes`() {
            Self.record("ISO.`32000`.`2`.COS.StringValue.init(pdfStringBytes:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.COS.StringValue(pdfStringBytes: [Byte(bitPattern: 1)]))
            }
        }
        @Test
        func `a reference allocates nothing into a buffer with room, growing it is the owner of the buffer`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(64)
            Self.record("ISO.`32000`.`2`.COS.IndirectReference.serialize(_:into:)", expected: 0) {
                ISO.`32000`.`2`.COS.IndirectReference.serialize(.init(objectNumber: 123_456), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a stream writes its keys in order, which takes one array of its entries`() {
            let stream = ISO.`32000`.`2`.COS.Stream(dictionary: [.type: .null], data: [Byte(bitPattern: 1)])
            var buffer: [Byte] = []
            buffer.reserveCapacity(64)
            Self.record("ISO.`32000`.`2`.COS.Stream.serialize(_:into:)", expected: 1) {
                ISO.`32000`.`2`.COS.Stream.serialize(stream, into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a stream description grows the buffer of its syntax twice and returns a string`() {
            let stream = ISO.`32000`.`2`.COS.Stream(data: [Byte(bitPattern: 1)])
            Self.record("ISO.`32000`.`2`.COS.Stream.description", expected: 3) {
                Benchmark.consume(stream.description)
            }
        }

        @Test
        func `a name is spelled as a value is`() {
            Self.record("ISO.`32000`.`2`.COS.Name.init(spellingOf:)", expected: 0) {
                do { Benchmark.consume(try ISO.`32000`.`2`.COS.Name(spellingOf: Spelling.a)) } catch {}
            }
        }

        @Test
        func `a date description is the returned string`() {
            let date = ISO.`32000`.`2`.Date(year: 2026, month: 12, day: 25)
            Self.record("ISO.`32000`.`2`.Date.description", expected: 1) {
                Benchmark.consume(date.description)
            }
        }
    }
#endif
