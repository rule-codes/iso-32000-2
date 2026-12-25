import ISO
import ISO_32000_2

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_1950
    import ISO_32000_2_Flate
    import Synchronization
    import Testing

    extension Allocations {
        @Test
        func `a flate writer keeps its compression closure`() {
            Self.record("ISO.`32000`.`2`.Writer.flate(level:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.Writer.flate())
            }
        }

        @Test
        func `a compression with a level is the closure the returned value keeps`() {
            Self.record("ISO.`32000`.`2`.StreamCompression.flate(level:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.StreamCompression.flate(level: .balanced))
            }
        }
    }
#endif
