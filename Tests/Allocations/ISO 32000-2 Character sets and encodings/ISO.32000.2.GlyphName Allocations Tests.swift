import ISO
import ISO_32000_2

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import ISO_32000_2_Terms_and_definitions
    import ISO_32000_2_Character_sets_and_encodings
    import Synchronization
    import Testing

    private struct Code: ISO.`32000`.`2`.WinAnsiEncoding.Code.Serializable, ISO.`32000`.`2`.PDFDocEncoding.Code.Serializable, ISO.`32000`.`2`.StandardEncoding.Code.Serializable, ISO.`32000`.`2`
            .MacRomanEncoding.Code.Serializable, ISO.`32000`.`2`.SymbolEncoding.Code.Serializable, ISO.`32000`.`2`.ZapfDingbatsEncoding.Code.Serializable
    {
        typealias Error = Never

        init<Bytes: Swift::Collection>(winAnsi bytes: Bytes, in context: Void) where Bytes.Element == Byte {}

        static func serialize<Buffer: RangeReplaceableCollection>(
            winAnsi serializable: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte {}

        init<Bytes: Swift::Collection>(pdfDoc bytes: Bytes, in context: Void) where Bytes.Element == Byte {}

        static func serialize<Buffer: RangeReplaceableCollection>(
            pdfDoc serializable: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte {}

        init<Bytes: Swift::Collection>(standard bytes: Bytes, in context: Void) where Bytes.Element == Byte {}

        static func serialize<Buffer: RangeReplaceableCollection>(
            standard serializable: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte {}

        init<Bytes: Swift::Collection>(macRoman bytes: Bytes, in context: Void) where Bytes.Element == Byte {}

        static func serialize<Buffer: RangeReplaceableCollection>(
            macRoman serializable: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte {}

        init<Bytes: Swift::Collection>(symbol bytes: Bytes, in context: Void) where Bytes.Element == Byte {}

        static func serialize<Buffer: RangeReplaceableCollection>(
            symbol serializable: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte {}

        init<Bytes: Swift::Collection>(zapfDingbats bytes: Bytes, in context: Void) where Bytes.Element == Byte {}

        static func serialize<Buffer: RangeReplaceableCollection>(
            zapfDingbats serializable: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte {}
    }

    extension Allocations {
        @Test
        func `a glyph name keeps its bytes`() {
            Self.record("ISO.`32000`.`2`.GlyphName.init(_:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.GlyphName("a"))
            }
        }

        @Test
        func `a glyph name decodes into a string`() {
            Self.record("String.init(_:)", expected: 1) {
                Benchmark.consume(String(ISO.`32000`.`2`.GlyphName.A))
            }
        }

        @Test
        func `WinAnsi bytes of a string are the returned array`() {
            Self.record("Array.init(winAnsi:)", expected: 1) {
                Benchmark.consume([Byte](winAnsi: "a"))
            }
        }

        @Test
        func `PDFDoc bytes of a string are the returned array`() {
            Self.record("Array.init(pdfDoc:)", expected: 1) {
                Benchmark.consume([Byte](pdfDoc: "a"))
            }
        }

        @Test
        func `Standard bytes of a string are the returned array`() {
            Self.record("Array.init(standard:)", expected: 1) {
                Benchmark.consume([Byte](standard: "a"))
            }
        }

        @Test
        func `MacRoman bytes of a string are the returned array`() {
            Self.record("Array.init(macRoman:)", expected: 1) {
                Benchmark.consume([Byte](macRoman: "a"))
            }
        }

        @Test
        func `Symbol bytes of a string are the returned array`() {
            Self.record("Array.init(symbol:)", expected: 1) {
                Benchmark.consume([Byte](symbol: "α"))
            }
        }

        @Test
        func `ZapfDingbats bytes of a string are the returned array`() {
            Self.record("Array.init(zapfDingbats:)", expected: 1) {
                Benchmark.consume([Byte](zapfDingbats: "✁"))
            }
        }

        @Test
        func `WinAnsi bytes with controls are one array`() {
            Self.record("Array.init(winAnsi:controls:)", expected: 1) {
                do { Benchmark.consume(try [Byte](winAnsi: "a", controls: .preserved)) } catch {}
            }
        }

        @Test
        func `bytes of a string under an encoding are one array`() {
            Self.record("Array.init(_:encoding:)", expected: 1) {
                Benchmark.consume([Byte]("a", encoding: ISO.`32000`.`2`.WinAnsiEncoding.self))
            }
        }

        @Test
        func `bytes under an encoding with controls are one array`() {
            Self.record("Array.init(_:encoding:controls:)", expected: 1) {
                do { Benchmark.consume(try [Byte]("a", encoding: ISO.`32000`.`2`.WinAnsiEncoding.self, controls: .preserved)) } catch {}
            }
        }

        @Test
        func `a string decodes under an encoding`() {
            let bytes = [Byte](repeating: Byte(bitPattern: 65), count: 32)
            Self.record("String.init(_:encoding:)", expected: 1) {
                Benchmark.consume(String(bytes, encoding: ISO.`32000`.`2`.WinAnsiEncoding.self))
            }
        }

        @Test
        func `a string decodes under an encoding with replacement`() {
            let bytes = [Byte](repeating: Byte(bitPattern: 65), count: 32)
            Self.record("String.init(_:encoding:replacement:)", expected: 1) {
                Benchmark.consume(String(bytes, encoding: ISO.`32000`.`2`.WinAnsiEncoding.self, replacement: .enabled))
            }
        }

        @Test
        func `an encoding asks for a scalar`() {
            Self.record("ISO.`32000`.`2`.Encoding.canEncode(_:)", expected: 0) {
                Benchmark.consume(ISO.`32000`.`2`.WinAnsiEncoding.canEncode("a"))
            }
        }

        @Test
        func `an encoding returns the bytes of scalars`() {
            let scalars: [Unicode.Scalar] = ["a"]
            Self.record("ISO.`32000`.`2`.Encoding.encode(_:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.WinAnsiEncoding.encode(scalars))
            }
        }

        @Test
        func `a WinAnsi code reads without a context`() {
            Self.record("ISO.`32000`.`2`.WinAnsiEncoding.Code.Serializable.init(winAnsi:)", expected: 0) {
                do { Benchmark.consume(try Code(winAnsi: CollectionOfOne(Byte(bitPattern: 65)))) } catch {}
            }
        }

        @Test
        func `a PDFDoc code reads without a context`() {
            Self.record("ISO.`32000`.`2`.PDFDocEncoding.Code.Serializable.init(pdfDoc:)", expected: 0) {
                do { Benchmark.consume(try Code(pdfDoc: CollectionOfOne(Byte(bitPattern: 65)))) } catch {}
            }
        }

        @Test
        func `a Standard code reads without a context`() {
            Self.record("ISO.`32000`.`2`.StandardEncoding.Code.Serializable.init(standard:)", expected: 0) {
                do { Benchmark.consume(try Code(standard: CollectionOfOne(Byte(bitPattern: 65)))) } catch {}
            }
        }

        @Test
        func `a MacRoman code reads without a context`() {
            Self.record("ISO.`32000`.`2`.MacRomanEncoding.Code.Serializable.init(macRoman:)", expected: 0) {
                do { Benchmark.consume(try Code(macRoman: CollectionOfOne(Byte(bitPattern: 65)))) } catch {}
            }
        }

        @Test
        func `a Symbol code reads without a context`() {
            Self.record("ISO.`32000`.`2`.SymbolEncoding.Code.Serializable.init(symbol:)", expected: 0) {
                do { Benchmark.consume(try Code(symbol: CollectionOfOne(Byte(bitPattern: 65)))) } catch {}
            }
        }

        @Test
        func `a ZapfDingbats code reads without a context`() {
            Self.record("ISO.`32000`.`2`.ZapfDingbatsEncoding.Code.Serializable.init(zapfDingbats:)", expected: 0) {
                do { Benchmark.consume(try Code(zapfDingbats: CollectionOfOne(Byte(bitPattern: 65)))) } catch {}
            }
        }
    }
#endif
