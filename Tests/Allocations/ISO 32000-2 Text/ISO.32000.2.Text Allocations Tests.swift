import ISO
import ISO_32000_2

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Cardinal
    import Geometry
    import ISO_14496_22
    import ISO_32000_2_Terms_and_definitions
    import ISO_32000_2_Syntax
    import ISO_32000_2_Graphics
    import ISO_32000_2_Text
    import ISO_32000_2_Character_sets_and_encodings
    import Ownership
    import Space
    import Synchronization
    import Testing

    extension Allocations {
        @Test
        func `a text keeps its encoded bytes`() {
            Self.record("ISO.`32000`.`2`.Text.init(_:state:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.Text("a"))
            }
        }

        @Test
        func `the width of a text makes no copy of it`() {
            Self.record("ISO.`32000`.`2`.Font.Metrics.width(of: String)", expected: 0) {
                do { Benchmark.consume(try ISO.`32000`.`2`.Font.Metrics.helvetica.width(of: "a")) } catch {}
            }
        }

        @Test
        func `refusing short font data`() {
            Self.record("ISO.`32000`.`2`.Font.Embedded.init(data:)", expected: 1) {
                do { Benchmark.consume(try ISO.`32000`.`2`.Font.Embedded(data: [Byte(bitPattern: 1)])) } catch {}
            }
        }

        @Test
        func `a builder keeps what setFillColorGray(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setFillColorGray(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setFillColorGray(0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setStrokeColorGray(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setStrokeColorGray(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setStrokeColorGray(0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setFillColorRGB(r:g:b:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setFillColorRGB(r:g:b:)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setFillColorRGB(r: 0.5, g: 0.5, b: 0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setStrokeColorRGB(r:g:b:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setStrokeColorRGB(r:g:b:)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setStrokeColorRGB(r: 0.5, g: 0.5, b: 0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setFillColorCMYK(c:m:y:k:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setFillColorCMYK(c:m:y:k:)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setFillColorCMYK(c: 0.5, m: 0.5, y: 0.5, k: 0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setStrokeColorCMYK(c:m:y:k:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setStrokeColorCMYK(c:m:y:k:)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setStrokeColorCMYK(c: 0.5, m: 0.5, y: 0.5, k: 0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setTextLeading(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setTextLeading(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setTextLeading(.inch)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setCharacterSpacing(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setCharacterSpacing(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setCharacterSpacing(.inch)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setWordSpacing(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setWordSpacing(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setWordSpacing(.inch)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setMiterLimit(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setMiterLimit(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setMiterLimit(.inch)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setLineWidth(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setLineWidth(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setLineWidth(.inch)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what rectangle(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.rectangle(_:)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.rectangle(.a4)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what paintXObject(name:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.paintXObject(name:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.paintXObject(name: .f1)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what beginMarkedContent(tag:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.beginMarkedContent(tag:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.beginMarkedContent(tag: .f1)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what beginMarkedContent(tag:properties:) writes`() {
            let properties = ISO.`32000`.`2`.COS.Dictionary()
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.beginMarkedContent(tag:properties:)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.beginMarkedContent(tag: .f1, properties: properties)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what showText(_: [Byte]) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.showText(_: [Byte])", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.showText([Byte(bitPattern: 1)])
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps the text it encodes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.showText(_: String)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                do { try builder.showText("a") } catch {}
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what beginActualTextSpan(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.beginActualTextSpan(_:)", expected: 5) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.beginActualTextSpan("a")
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps the image it draws`() {
            let image = ISO.`32000`.`2`.Image(
                pixelWidth: Cardinal.one,
                pixelHeight: Cardinal.one,
                colorSpace: .deviceGray,
                bitsPerComponent: Cardinal.one,
                filter: .dctDecode,
                data: [Byte(bitPattern: 1)]
            )
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.drawImage(_:in:)", expected: 4) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.drawImage(image, in: .a4)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `the metrics of a font keep its widths`() {
            let fontFile = ISO.`14496`.`22`.FontFile(
                data: [Byte(bitPattern: 1)],
                head: ISO.`14496`.`22`.HeadTable(),
                hhea: ISO.`14496`.`22`.HheaTable(ascender: 1, descender: 1, lineGap: 1, advanceWidthMax: 1, numberOfHMetrics: 1),
                hmtx: ISO.`14496`.`22`.HmtxTable(
                    hMetrics: [ISO.`14496`.`22`.LongHorMetric(advanceWidth: 1, leftSideBearing: 1)],
                    leftSideBearings: [1],
                    numberOfHMetrics: 1
                ),
                maxp: ISO.`14496`.`22`.MaxpTable(numGlyphs: 1),
                cmap: ISO.`14496`.`22`.CmapTable(
                    version: 1,
                    encodingRecords: [ISO.`14496`.`22`.EncodingRecord(platformID: .unicode, encodingID: 1, subtableOffset: 1)],
                    unicodeMapping: [1: 1]
                ),
                name: ISO.`14496`.`22`.NameTable(format: 1, nameRecords: [], strings: [:]),
                post: ISO.`14496`.`22`.PostTable(
                    version: ISO.`14496`.`22`.Fixed(integer: 1, fraction: 1),
                    italicAngle: 1.5,
                    underlinePosition: 1,
                    underlineThickness: 1,
                    isFixedPitch: true
                )
            )
            Self.record("ISO.`32000`.`2`.Font.Metrics.init(fontFile:)", expected: 2) {
                do { Benchmark.consume(try ISO.`32000`.`2`.Font.Metrics(fontFile: fontFile)) } catch {}
            }
        }

        @Test
        func `a font keeps its parts in one box`() {
            Self.record("ISO.`32000`.`2`.Font.init(baseFontName:resourceName:metrics:pitch:weight:style:family:embeddedSource:)", expected: 1) {
                Benchmark.consume(
                    ISO.`32000`.`2`.Font(
                        baseFontName: .f1,
                        resourceName: .f1,
                        metrics: .helvetica,
                        pitch: .fixed,
                        weight: .regular,
                        style: .normal,
                        family: .helvetica
                    )
                )
            }
        }
        @Test
        func `a builder writes a curve to points into content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            let point = ISO.`32000`.`2`.UserSpace.Coordinate(x: 1, y: 2)
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.curveTo(control1:control2:end:)", expected: 0) {
                builder.curveTo(control1: point, control2: point, end: point)
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a builder writes a line to a point into content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            let point = ISO.`32000`.`2`.UserSpace.Coordinate(x: 1, y: 2)
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.lineTo(_:)", expected: 0) {
                builder.lineTo(point)
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a builder writes a move to a point into content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            let point = ISO.`32000`.`2`.UserSpace.Coordinate(x: 1, y: 2)
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.moveTo(_:)", expected: 0) {
                builder.moveTo(point)
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a builder writes a rectangle into content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.rectangle(x:y:width:height:)", expected: 0) {
                builder.rectangle(x: 1, y: 2, width: 3, height: 4)
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a builder writes a turn in degrees into content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.rotate(_: Angle.Degree.Value<Double>)", expected: 0) {
                builder.rotate(Angle.Degree.Value<Double>(30))
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a builder writes a turn in radians into content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.rotate(_: Angle.Radian.Value<Double>)", expected: 0) {
                builder.rotate(Angle.Radian.Value<Double>(1))
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a builder writes a scale into content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.scale(x:y:)", expected: 0) {
                builder.scale(x: 2, y: 3)
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a builder writes a horizontal scaling into content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setHorizontalScaling(_:)", expected: 0) {
                builder.setHorizontalScaling(1.5)
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a builder writes a text matrix into content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setTextMatrix(a:b:c:d:e:f:)", expected: 0) {
                builder.setTextMatrix(a: 1.5, b: 0, c: 0, d: 1.5, e: 100.25, f: 200.5)
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a builder writes a text rise into content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setTextRise(_:)", expected: 0) {
                builder.setTextRise(2)
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a builder writes a transform into content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.transform(a:b:c:d:e:f:)", expected: 0) {
                builder.transform(a: 1, b: 0, c: 0, d: 1, e: 2, f: 3)
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a builder writes a translation into content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.translate(dx:dy:)", expected: 0) {
                builder.translate(dx: 2, dy: 3)
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a builder sets a font in content with room`() {
            var builder = ISO.`32000`.`2`.Content.Stream.Builder()
            builder.data.reserveCapacity(1024)
            builder.fontsUsed.reserveCapacity(4)
            let font = ISO.`32000`.`2`.Font.helvetica
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setFont(_:size:)", expected: 0) {
                builder.setFont(font, size: 12)
                builder.data.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `metrics allocate only the widths they keep`() {
            let widths = [65: 500] as [UInt32: UInt16]
            Self.record("ISO.`32000`.`2`.Font.Metrics.init(widths:defaultWidth:ascender:descender:capHeight:xHeight:leading:unitsPerEm:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.Font.Metrics(widths: widths, defaultWidth: 500, ascender: 700, descender: 200, capHeight: 700, xHeight: 500))
            }
        }

        @Test
        func `a stack sets its font size in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.GraphicsState())
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.setFontSize(_:)", expected: 0) {
                stack.setFontSize(12)
            }
        }

        @Test
        func `a stack sets its leading in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.GraphicsState())
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.setLeading(_:)", expected: 0) {
                stack.setLeading(2)
            }
        }

        @Test
        func `a stack sets its rise in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.GraphicsState())
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.setRise(_:)", expected: 0) {
                stack.setRise(2)
            }
        }

        @Test
        func `a stack sets its character spacing in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.GraphicsState())
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.setCharacterSpacing(_:)", expected: 0) {
                stack.setCharacterSpacing(2)
            }
        }

        @Test
        func `a stack sets its word spacing in place`() {
            var stack = ISO.`32000`.`2`.Graphics.State.Stack(initial: ISO.`32000`.`2`.GraphicsState())
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.setWordSpacing(_:)", expected: 0) {
                stack.setWordSpacing(2)
            }
        }

        @Test
        func `a height scales to a size`() {
            let height = ISO.`32000`.`2`.FontDesign.Height(700)
            Self.record("ISO.`32000`.`2`.FontDesign.Height.scaled(by:unitsPerEm:)", expected: 0) {
                Benchmark.consume(height.scaled(by: 12))
            }
        }

        @Test
        func `a font descriptor holds its values`() {
            let box = ISO.`32000`.`2`.Text.FontDescriptors.Descriptor.BoundingBox(llx: 0, lly: -200, urx: 1000, ury: 900)
            Self.record("ISO.`32000`.`2`.Text.FontDescriptors.Descriptor.init(fontName:fontBBox:italicAngle:ascent:descent:leading:capHeight:xHeight:stemV:stemH:missingWidth:flags:)", expected: 0) {
                Benchmark.consume(
                    ISO.`32000`.`2`.Text.FontDescriptors.Descriptor(
                        fontName: .f1,
                        fontBBox: box,
                        italicAngle: 0,
                        ascent: 700,
                        descent: -200,
                        capHeight: 700,
                        xHeight: 500,
                        stemV: 80,
                        flags: .nonsymbolic
                    )
                )
            }
        }
    }
#endif
