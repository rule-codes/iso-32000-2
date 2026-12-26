import ISO
import ISO_32000_2

#if (os(macOS) || os(Linux)) && !DEBUG && PNG
    import Benchmark
    import Byte
    import ISO_32000_2_Graphics
    import ISO_32000_2_PNG
    import Testing

    extension Allocations {
        @Test
        func `refusing a short png`() {
            Self.record("ISO.`32000`.`2`.Image.init(png:compressionLevel:)", expected: 2) {
                do { Benchmark.consume(try ISO.`32000`.`2`.Image(png: [Byte(bitPattern: 1)])) } catch {}
            }
        }
    }
#endif
