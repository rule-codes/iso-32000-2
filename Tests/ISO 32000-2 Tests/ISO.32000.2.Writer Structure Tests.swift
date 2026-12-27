import Byte
import Cardinal
import Foundation
import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import IETF_RFC_3986
import IETF_RFC_5646
import ISO
import ISO_32000_2
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Graphics
import ISO_32000_2_Interactive_features
import ISO_32000_2_Syntax
import ISO_32000_2_Terms_and_definitions
import Ordinal
import Tagged
import Testing

@testable import ISO_32000_2_Text

extension `ISO.32000.2.Writer Tests` {
    @Suite
    struct Structure {

        static func text(_ document: ISO.`32000`.`2`.Document) throws -> String {
            var writer = ISO.`32000`.`2`.Writer()
            return try String(decoding: writer.write(document), as: UTF8.self)
        }

        static let onePage = [ISO.`32000`.`2`.Page.empty(size: .letter)]

        @Test
        func `writing after existing bytes keeps offsets relative to the document`() throws {
            let document = ISO.`32000`.`2`.Document(
                info: ISO.`32000`.`2`.Document.Info(title: "Offsets"),
                pages: Self.onePage
            )
            var writer = ISO.`32000`.`2`.Writer()
            let fresh = try writer.write(document)

            let prefix = Array("leading bytes that are not part of the PDF\n".utf8).map(Byte.init(bitPattern:))
            var buffer = prefix
            try writer.write(document, into: &buffer)

            #expect(Array(buffer.dropFirst(prefix.count)) == fresh)

            let str = String(decoding: fresh, as: UTF8.self)
            let lines = str.split(separator: "\n", omittingEmptySubsequences: false).map(String.init)
            let startxref = try #require(lines.firstIndex(of: "startxref"))
            let xrefOffset = try #require(Int(lines[startxref + 1]))
            #expect(fresh[xrefOffset...].starts(with: Array("xref\n".utf8).map(Byte.init(bitPattern:))))

            let xrefLine = try #require(lines.firstIndex(of: "xref"))
            let header = lines[xrefLine + 1].split(separator: " ")
            let count = try #require(Int(header[1]))
            let entries = lines[(xrefLine + 3)..<(xrefLine + 2 + count)]
            for (objectNumber, entry) in zip(1..., entries) {
                let offset = try #require(Int(entry.prefix(10)))
                let expected = Array("\(objectNumber) 0 obj\n".utf8).map(Byte.init(bitPattern:))
                #expect(fresh[offset...].starts(with: expected), "object \(objectNumber) at \(offset)")
            }
        }

        @Test
        func `an outline destination past the last page is reported`() throws {
            let document = ISO.`32000`.`2`.Document(
                pages: Self.onePage,
                outline: ISO.`32000`.`2`.Outline.Root(items: [
                    ISO.`32000`.`2`.Outline.Item(title: "Missing", destination: .fit(page: 3))
                ])
            )
            #expect(throws: ISO.`32000`.`2`.Writer.Error.pageOutOfRange(index: 3, pageCount: 1)) {
                try Self.text(document)
            }
        }

        @Test
        func `a destination in a document without pages is reported, not trapped`() throws {
            let document = ISO.`32000`.`2`.Document(
                pages: [],
                outline: ISO.`32000`.`2`.Outline.Root(items: [
                    ISO.`32000`.`2`.Outline.Item(title: "Nowhere", destination: .fit(page: 0))
                ])
            )
            #expect(throws: ISO.`32000`.`2`.Writer.Error.pageOutOfRange(index: 0, pageCount: 0)) {
                try Self.text(document)
            }
        }

        @Test
        func `a link annotation destination past the last page is reported`() throws {
            let link = ISO.`32000`.`2`.Annotation(
                rect: .letter,
                content: .link(ISO.`32000`.`2`.Annotation.Link(destination: .xyz(page: -1, left: nil, top: nil, zoom: nil)))
            )
            let document = ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(mediaBox: .letter, annotations: [link])])
            #expect(throws: ISO.`32000`.`2`.Writer.Error.pageOutOfRange(index: -1, pageCount: 1)) {
                try Self.text(document)
            }
        }

        @Test
        func `a link annotation writes its common entries and its link entries`() throws {
            let link = ISO.`32000`.`2`.Annotation(
                rect: .letter,
                content: .link(
                    ISO.`32000`.`2`.Annotation.Link(uri: try IETF.RFC.`3986`.URI("https://example.com"), highlightMode: .outline)
                ),
                contents: "Example",
                name: "link-1",
                modificationDate: ISO.`32000`.`2`.Date(year: 2026, month: 1, day: 1),
                border: ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border(width: 2, dashArray: [3, 2]),
                color: .rgb(1, 0, 0),
                structParent: 7,
                fillOpacity: 0.5,
                strokeOpacity: 0.25,
                blendMode: .multiply,
                appearance: ISO.`32000`.`2`.InteractiveFeatures.Annotations.Appearance(
                    normal: .subdictionary(["Off": "", "On": "0 0 m 10 10 l S"])
                ),
                appearanceState: "On",
                flags: [.print]
            )
            let str = try Self.text(
                ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(mediaBox: .letter, annotations: [link])])
            )

            #expect(str.contains("/Contents (Example)"))
            #expect(str.contains("/NM (link-1)"))
            #expect(str.contains("/M (D:20260101000000)"))
            #expect(str.contains("/F 4"))
            #expect(str.contains("/H /O"))
            #expect(str.contains("/StructParent 7"))
            #expect(str.contains("/BM /Multiply"))
            #expect(str.contains("/CA "))
            #expect(str.contains("/ca "))
            #expect(str.contains("/C ["))
            #expect(str.contains("/AS /On"))
            #expect(str.contains("/AP <<"))
            #expect(str.contains("/Off "))
            #expect(str.ranges(of: "/Subtype /Form").count == 2)
            #expect(str.contains("0 0 m 10 10 l S"))

            let border = try #require(str.range(of: "/Border ["))
            let entries = str[border.upperBound...].prefix { $0 != "/" && $0 != ">" }
            #expect(entries.filter { $0 == "[" }.count == 1)
        }

        @Test
        func `a non-link annotation is reported instead of written without its entries`() throws {
            let note = ISO.`32000`.`2`.Annotation(rect: .letter, content: .text(ISO.`32000`.`2`.Annotation.Text()))
            let document = ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(mediaBox: .letter, annotations: [note])])
            #expect(throws: ISO.`32000`.`2`.Writer.Error.unsupportedAnnotation(.text)) {
                try Self.text(document)
            }
        }

        @Test
        func `an appearance state that is not a PDF name is reported`() throws {
            let link = ISO.`32000`.`2`.Annotation(
                rect: .letter,
                content: .link(ISO.`32000`.`2`.Annotation.Link(destination: .fit(page: 0))),
                appearanceState: "On Off"
            )
            let document = ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(mediaBox: .letter, annotations: [link])])
            #expect(throws: ISO.`32000`.`2`.Writer.Error.invalidName("On Off")) {
                try Self.text(document)
            }
        }

        @Test
        func `a closed outline item counts its would-be-visible descendants negatively`() throws {
            let closed = ISO.`32000`.`2`.Outline.Item(
                title: "Closed",
                target: .destination(.fit(page: 0)),
                children: [
                    ISO.`32000`.`2`.Outline.Item(
                        title: "A",
                        destination: .fit(page: 0),
                        children: [ISO.`32000`.`2`.Outline.Item(title: "A1", destination: .fit(page: 0))]
                    ),
                    ISO.`32000`.`2`.Outline.Item(title: "B", destination: .fit(page: 0)),
                ],
                isOpen: false
            )
            let str = try Self.text(
                ISO.`32000`.`2`.Document(pages: Self.onePage, outline: ISO.`32000`.`2`.Outline.Root(items: [closed]))
            )
            #expect(str.contains("/Count -3"))
            #expect(str.contains("/Count 1"))
            #expect(!str.contains("/Count 0"))
        }

        @Test
        func `an open outline item counts its visible descendants`() throws {
            let open = ISO.`32000`.`2`.Outline.Item(
                title: "Open",
                destination: .fit(page: 0),
                children: [
                    ISO.`32000`.`2`.Outline.Item(title: "A", destination: .fit(page: 0)),
                    ISO.`32000`.`2`.Outline.Item(title: "B", destination: .fit(page: 0)),
                ]
            )
            let str = try Self.text(
                ISO.`32000`.`2`.Document(pages: Self.onePage, outline: ISO.`32000`.`2`.Outline.Root(items: [open]))
            )
            #expect(str.contains("/Count 2"))
            #expect(str.contains("/Count 3"))
        }

        @Test
        func `outline action targets, colour and flags are written`() throws {
            let items = [
                ISO.`32000`.`2`.Outline.Item(
                    title: "Site",
                    target: .uri(ISO.`32000`.`2`.Action.URI(uri: try IETF.RFC.`3986`.URI("https://example.com"))),
                    color: IEC.`61966`.`2`.`1`.SRGB(r: 1, g: 0, b: 0),
                    flags: .bold
                ),
                ISO.`32000`.`2`.Outline.Item(
                    title: "Next",
                    target: .named(ISO.`32000`.`2`.Action.Named(name: .nextPage))
                ),
                ISO.`32000`.`2`.Outline.Item(
                    title: "Script",
                    target: .javaScript(ISO.`32000`.`2`.Action.JavaScript(script: "app.alert(1)"))
                ),
            ]
            let str = try Self.text(
                ISO.`32000`.`2`.Document(pages: Self.onePage, outline: ISO.`32000`.`2`.Outline.Root(items: items))
            )
            #expect(str.contains("/S /URI"))
            #expect(str.contains("example.com"))
            #expect(str.contains("/S /Named"))
            #expect(str.contains("/N /NextPage"))
            #expect(str.contains("/S /JavaScript"))
            #expect(str.contains("/JS"))
            #expect(str.contains("/C [1 0 0]"))
            #expect(str.contains("/F 2"))
        }

        @Test
        func `bleed, trim and art boxes are written`() throws {
            let page = ISO.`32000`.`2`.Page(
                mediaBox: .letter,
                bleedBox: .letter,
                trimBox: .letter,
                artBox: .letter
            )
            let str = try Self.text(ISO.`32000`.`2`.Document(pages: [page]))
            #expect(str.contains("/BleedBox"))
            #expect(str.contains("/TrimBox"))
            #expect(str.contains("/ArtBox"))
        }

        @Test
        func `viewer preferences that differ from the defaults are written`() throws {
            let viewer = ISO.`32000`.`2`.Viewer(
                hideToolbar: true,
                displayDocTitle: true,
                direction: .rightToLeft,
                print: ISO.`32000`.`2`.Viewer.Print(scaling: .none, numCopies: 2)
            )
            let str = try Self.text(ISO.`32000`.`2`.Document(pages: Self.onePage, viewer: viewer))
            #expect(str.contains("/ViewerPreferences"))
            #expect(str.contains("/HideToolbar true"))
            #expect(str.contains("/DisplayDocTitle true"))
            #expect(str.contains("/Direction /R2L"))
            #expect(str.contains("/PrintScaling /None"))
            #expect(str.contains("/NumCopies 2"))
            #expect(!str.contains("/HideMenubar"))
        }

        @Test
        func `default viewer preferences add nothing`() throws {
            let str = try Self.text(ISO.`32000`.`2`.Document(pages: Self.onePage, viewer: .default))
            #expect(!str.contains("/ViewerPreferences"))
        }

        @Test
        func `a font set in the content stream but absent from the resources is still written`() throws {
            let page = ISO.`32000`.`2`.Page(
                mediaBox: .letter,
                content: try ISO.`32000`.`2`.Content.Stream { builder in
                    builder.beginText()
                    builder.setFont(ISO.`32000`.`2`.Font.courier, size: 12)
                    try builder.showText("Courier")
                    builder.endText()
                }
            )
            let str = try Self.text(ISO.`32000`.`2`.Document(pages: [page]))
            #expect(str.contains("/BaseFont /Courier"))
            #expect(str.contains("/\(ISO.`32000`.`2`.Font.courier.resourceName.rawValue) "))
        }

        @Test
        func `an embedded font shows characters outside WinAnsi through their glyphs`() throws {
            let fontBytes = try `ISO.32000.2.Writer Tests`.latoRegular()
            let embedded = try ISO.`32000`.`2`.Font.Embedded(data: fontBytes)
            let font = try ISO.`32000`.`2`.Font(embedded: embedded, resourceName: try ISO.`32000`.`2`.COS.Name("CF1"))
            let glyph = try #require(embedded.glyph(of: "\u{0141}"))
            let page = ISO.`32000`.`2`.Page(
                mediaBox: .letter,
                content: try ISO.`32000`.`2`.Content.Stream { builder in
                    builder.beginText()
                    builder.setFont(font, size: 12)
                    try builder.showText("\u{0141}")
                    builder.endText()
                },
                resources: ISO.`32000`.`2`.Resources(fonts: [font.resourceName: font])
            )
            let str = try Self.text(ISO.`32000`.`2`.Document(pages: [page]))

            let hex = String(glyph, radix: 16, uppercase: true)
            let code = String(repeating: "0", count: 4 - hex.count) + hex
            #expect(str.contains("<\(code)> <0141>"))
            #expect(str.contains("/W [\(glyph) ["))
            #expect(str.contains("/CIDToGIDMap "))
        }

        @Test
        func `an embedded font refuses characters its glyphs do not cover`() throws {
            let embedded = try ISO.`32000`.`2`.Font.Embedded(data: try `ISO.32000.2.Writer Tests`.latoRegular())
            #expect(throws: ISO.`32000`.`2`.Unencodable(["\u{4E2D}"])) {
                try embedded.glyphCodes(of: "a\u{4E2D}a\u{4E2D}")
            }
        }

        static func objects(
            _ document: ISO.`32000`.`2`.Document,
            compression: ISO.`32000`.`2`.StreamCompression? = nil
        ) throws -> [String] {
            var writer = ISO.`32000`.`2`.Writer(compression: compression)
            let text = try String(decoding: writer.write(document).map(\.underlying), as: UTF8.self)
            return text.components(from: " 0 obj\n", to: "\nendobj\n")
        }

        static func square(_ side: Double) -> ISO.`32000`.`2`.UserSpace.Rectangle {
            .init(x: .quantized(0), y: .quantized(0), width: .quantized(side), height: .quantized(side))
        }

        static func image(
            _ space: ISO.`32000`.`2`.Image.Color.Space,
            _ filter: ISO.`32000`.`2`.Image.Filter,
            softMask: [Byte]? = nil
        ) -> ISO.`32000`.`2`.Image {
            ISO.`32000`.`2`.Image(
                pixelWidth: Cardinal(UInt(3)),
                pixelHeight: Cardinal(UInt(2)),
                colorSpace: space,
                bitsPerComponent: Cardinal(UInt(8)),
                filter: filter,
                data: [Byte(bitPattern: 0x41)],
                softMask: softMask
            )
        }

        @Test
        func `the information dictionary holds each entry under its key`() throws {
            let info = ISO.`32000`.`2`.Document.Info(
                title: "t",
                author: "a",
                subject: "s",
                keywords: "k",
                creator: "c",
                producer: "p",
                creationDate: ISO.`32000`.`2`.Date(year: 2026, month: 1, day: 2),
                modificationDate: ISO.`32000`.`2`.Date(year: 2026, month: 3, day: 4)
            )
            let objects = try Self.objects(ISO.`32000`.`2`.Document(info: info, pages: [.empty()]))
            #expect(
                objects.last
                    == "<< /Author (a) /CreationDate (D:20260102000000) /Creator (c) /Keywords (k) /ModDate (D:20260304000000) /Producer (p) /Subject (s) /Title (t)>>"
            )
        }

        @Test
        func `each viewer preference that differs from its default is an entry`() throws {
            let viewer = ISO.`32000`.`2`.Viewer(
                hideToolbar: true,
                hideMenubar: true,
                hideWindowUI: true,
                fitWindow: true,
                centerWindow: true,
                displayDocTitle: true,
                nonFullScreenPageMode: .useThumbs,
                direction: .rightToLeft,
                view: ISO.`32000`.`2`.Viewer.View(area: .mediaBox, clip: .bleedBox),
                print: ISO.`32000`.`2`.Viewer.Print(
                    area: .trimBox,
                    clip: .artBox,
                    scaling: .none,
                    duplex: .duplexFlipLongEdge,
                    pickTrayByPDFSize: false,
                    pageRange: [.init(first: Ordinal(UInt(1)), last: Ordinal(UInt(3))), .init(page: Ordinal(UInt(5)))],
                    numCopies: Cardinal(UInt(2))
                ),
                enforce: [.printScaling]
            )
            let objects = try Self.objects(ISO.`32000`.`2`.Document(pages: [.empty()], viewer: viewer))
            #expect(
                objects.last
                    == """
                    << /Pages 1 0 R \
                    /Type /Catalog \
                    /ViewerPreferences << /CenterWindow true /Direction /R2L /DisplayDocTitle true \
                    /Duplex /DuplexFlipLongEdge /Enforce [/PrintScaling] /FitWindow true \
                    /HideMenubar true /HideToolbar true /HideWindowUI true /NonFullScreenPageMode /UseThumbs \
                    /NumCopies 2 /PickTrayByPDFSize false \
                    /PrintArea /TrimBox /PrintClip /ArtBox /PrintPageRange [1 3 5 5] \
                    /PrintScaling /None /ViewArea /MediaBox /ViewClip /BleedBox>>>>
                    """
            )
        }

        @Test
        func `an empty page range is no entry`() throws {
            let viewer = ISO.`32000`.`2`.Viewer(hideToolbar: true, print: ISO.`32000`.`2`.Viewer.Print(pageRange: []))
            let objects = try Self.objects(ISO.`32000`.`2`.Document(pages: [.empty()], viewer: viewer))
            #expect(objects.last == "<< /Pages 1 0 R /Type /Catalog /ViewerPreferences << /HideToolbar true>>>>")
        }

        @Test
        func `a link annotation holds each entry under its key`() throws {
            let link = ISO.`32000`.`2`.Annotation(
                rect: Self.square(10),
                content: .link(ISO.`32000`.`2`.Annotation.Link(uri: try IETF.RFC.`3986`.URI("https://example.com"), highlightMode: .push)),
                contents: "c",
                name: "n",
                modificationDate: ISO.`32000`.`2`.Date(year: 2026, month: 1, day: 1),
                border: ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border(
                    horizontalRadius: 1,
                    verticalRadius: 2,
                    width: 3,
                    dashArray: [4, 5]
                ),
                color: .rgb(1, 0, 0.5),
                structParent: Ordinal(UInt(7)),
                fillOpacity: 0.5,
                strokeOpacity: 0.25,
                blendMode: .colorDodge,
                language: try IETF.RFC.`5646`.Tag("nl"),
                appearance: ISO.`32000`.`2`.InteractiveFeatures.Annotations.Appearance(
                    normal: .subdictionary(["On": "n", "Off": "f"]),
                    rollover: .stream("r"),
                    down: .stream("d")
                ),
                appearanceState: "On",
                flags: [.print, .locked]
            )
            let objects = try Self.objects(ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(mediaBox: Self.square(10), annotations: [link])]))
            #expect(
                objects == [
                    "<< /BBox [0 0 10 10] /Length 1 /Subtype /Form /Type /XObject>>\nstream\nf\nendstream",
                    "<< /BBox [0 0 10 10] /Length 1 /Subtype /Form /Type /XObject>>\nstream\nn\nendstream",
                    "<< /BBox [0 0 10 10] /Length 1 /Subtype /Form /Type /XObject>>\nstream\nr\nendstream",
                    "<< /BBox [0 0 10 10] /Length 1 /Subtype /Form /Type /XObject>>\nstream\nd\nendstream",
                    "<< /A << /S /URI /URI (https://example.com)>> /AP << /D 7 0 R /N << /Off 4 0 R /On 5 0 R>> /R 6 0 R>> /AS /On /BM /ColorDodge /Border [1 2 3 [4 5]] /C [1 0 0.5] /CA 0.25 /Contents (c) /F 132 /H /P /Lang (nl) /M (D:20260101000000) /NM (n) /Rect [0 0 10 10] /StructParent 7 /Subtype /Link /Type /Annot /ca 0.5>>",
                    "<< /Annots [3 0 R] /MediaBox [0 0 10 10] /Parent 1 0 R /Resources << /ProcSet [/PDF /Text]>> /Type /Page>>",
                    "<< /Count 1 /Kids [2 0 R] /Type /Pages>>",
                    "<< /Pages 1 0 R /Type /Catalog>>",
                ]
            )
        }

        @Test(arguments: [
            (ISO.`32000`.`2`.Annotation.Color.transparent, "[]"),
            (.gray(0.5), "[0.5]"),
            (.cmyk(cyan: 0, magenta: 0.25, yellow: 0.5, black: 1), "[0 0.25 0.5 1]"),
        ])
        func `an annotation colour has one number per component`(color: ISO.`32000`.`2`.Annotation.Color, written: String) throws {
            let link = ISO.`32000`.`2`.Annotation(rect: Self.square(1), content: .link(.init(destination: .fit(page: 0))), color: color)
            let objects = try Self.objects(ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(mediaBox: Self.square(1), annotations: [link])]))
            #expect(objects.first == "<< /C \(written) /Dest [2 0 R /Fit] /Rect [0 0 1 1] /Subtype /Link /Type /Annot>>")
        }

        @Test
        func `an outline links each item to its parent, its siblings and its children`() throws {
            func item(_ title: String, _ children: [ISO.`32000`.`2`.Outline.Item] = [], isOpen: Bool = true) -> ISO.`32000`.`2`.Outline.Item {
                ISO.`32000`.`2`.Outline.Item(title: title, target: .none, children: children, isOpen: isOpen)
            }
            let outline = ISO.`32000`.`2`.Outline.Root(items: [
                item("a", [item("b", [item("c")]), item("d"), item("e")]),
                item("f"),
                item("g", [item("h", [item("i")])], isOpen: false),
            ])
            let objects = try Self.objects(ISO.`32000`.`2`.Document(pages: [.empty()], outline: outline))
            #expect(
                objects == [
                    "<< /MediaBox [0 0 595.28 841.89] /Parent 1 0 R /Resources << /ProcSet [/PDF /Text]>> /Type /Page>>",
                    "<< /Count 1 /Kids [2 0 R] /Type /Pages>>",
                    "<< /Count 7 /First 4 0 R /Last 10 0 R /Type /Outlines>>",
                    "<< /Count 4 /First 5 0 R /Last 8 0 R /Next 9 0 R /Parent 3 0 R /Title (a)>>",
                    "<< /Count 1 /First 6 0 R /Last 6 0 R /Next 7 0 R /Parent 4 0 R /Title (b)>>",
                    "<< /Parent 5 0 R /Title (c)>>",
                    "<< /Next 8 0 R /Parent 4 0 R /Prev 5 0 R /Title (d)>>",
                    "<< /Parent 4 0 R /Prev 7 0 R /Title (e)>>",
                    "<< /Next 10 0 R /Parent 3 0 R /Prev 4 0 R /Title (f)>>",
                    "<< /Count -2 /First 11 0 R /Last 11 0 R /Parent 3 0 R /Prev 9 0 R /Title (g)>>",
                    "<< /Count 1 /First 12 0 R /Last 12 0 R /Parent 10 0 R /Title (h)>>",
                    "<< /Parent 11 0 R /Title (i)>>",
                    "<< /Outlines 3 0 R /Pages 1 0 R /Type /Catalog>>",
                ]
            )
        }

        @Test
        func `an outline item writes its action, colour and flags`() throws {
            let color = IEC.`61966`.`2`.`1`.SRGB(r: 1, g: 0, b: 0.5)
            let items = [
                ISO.`32000`.`2`.Outline.Item(
                    title: "u",
                    target: .uri(ISO.`32000`.`2`.Action.URI(uri: try IETF.RFC.`3986`.URI("https://example.com"), isMap: true)),
                    color: color,
                    flags: [.italic, .bold]
                ),
                ISO.`32000`.`2`.Outline.Item(title: "n", target: .named(ISO.`32000`.`2`.Action.Named(name: .lastPage))),
                ISO.`32000`.`2`.Outline.Item(title: "j", target: .javaScript(ISO.`32000`.`2`.Action.JavaScript(script: "s"))),
            ]
            let objects = try Self.objects(ISO.`32000`.`2`.Document(pages: [], outline: ISO.`32000`.`2`.Outline.Root(items: items)))
            #expect(
                objects == [
                    "<< /Count 0 /Kids [] /Type /Pages>>",
                    "<< /Count 3 /First 3 0 R /Last 5 0 R /Type /Outlines>>",
                    "<< /A << /IsMap true /S /URI /URI (https://example.com)>> /C [1 0 0.5] /F 3 /Next 4 0 R /Parent 2 0 R /Title (u)>>",
                    "<< /A << /N /LastPage /S /Named>> /Next 5 0 R /Parent 2 0 R /Prev 3 0 R /Title (n)>>",
                    "<< /A << /JS (s) /S /JavaScript>> /Parent 2 0 R /Prev 4 0 R /Title (j)>>",
                    "<< /Outlines 2 0 R /Pages 1 0 R /Type /Catalog>>",
                ]
            )
        }

        @Test
        func `each destination writes its page, its name and its numbers`() throws {
            let destinations: [ISO.`32000`.`2`.Destination] = [
                .xyz(page: 0, left: .quantized(1), top: .quantized(2), zoom: 3),
                .fit(page: 0),
                .fitH(page: 0, top: .quantized(2)),
                .fitV(page: 0, left: .quantized(1)),
                .fitR(page: 0, left: .quantized(1), bottom: .quantized(2), right: .quantized(3), top: .quantized(4)),
                .fitB(page: 0),
                .fitBH(page: 0, top: .quantized(2)),
                .fitBV(page: 0, left: .quantized(1)),
                .named("n"),
            ]
            let links = destinations.map { ISO.`32000`.`2`.Annotation(rect: Self.square(1), content: .link(.init(destination: $0))) }
            let objects = try Self.objects(ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(mediaBox: Self.square(1), annotations: links)]))
            let written = [
                "[2 0 R /XYZ 1 2 3]", "[2 0 R /Fit]", "[2 0 R /FitH 2]", "[2 0 R /FitV 1]", "[2 0 R /FitR 1 2 3 4]",
                "[2 0 R /FitB]", "[2 0 R /FitBH 2]", "[2 0 R /FitBV 1]", "(n)",
            ]
            #expect(
                objects.prefix(written.count)
                    == written.map { "<< /Dest \($0) /Rect [0 0 1 1] /Subtype /Link /Type /Annot>>" }[...]
            )
        }

        @Test
        func `a page writes the boxes, the rotation and the streams it has`() throws {
            let page = ISO.`32000`.`2`.Page(
                mediaBox: Self.square(10),
                cropBox: Self.square(9),
                bleedBox: Self.square(8),
                trimBox: Self.square(7),
                artBox: Self.square(6),
                rotation: .quarter,
                contents: [ISO.`32000`.`2`.Content.Stream(data: []), ISO.`32000`.`2`.Content.Stream(data: [])]
            )
            let upright = ISO.`32000`.`2`.Page(mediaBox: Self.square(1), contents: [ISO.`32000`.`2`.Content.Stream(data: [])])
            let objects = try Self.objects(ISO.`32000`.`2`.Document(pages: [page, upright]))
            #expect(
                objects == [
                    "<< /Length 0>>\nstream\n\nendstream",
                    "<< /Length 0>>\nstream\n\nendstream",
                    "<< /Length 0>>\nstream\n\nendstream",
                    "<< /ArtBox [0 0 6 6] /BleedBox [0 0 8 8] /Contents [1 0 R 2 0 R] /CropBox [0 0 9 9] /MediaBox [0 0 10 10] /Parent 4 0 R /Resources << /ProcSet [/PDF /Text]>> /Rotate 90 /TrimBox [0 0 7 7] /Type /Page>>",
                    "<< /Contents 3 0 R /MediaBox [0 0 1 1] /Parent 4 0 R /Resources << /ProcSet [/PDF /Text]>> /Type /Page>>",
                    "<< /Count 2 /Kids [5 0 R 6 0 R] /Type /Pages>>",
                    "<< /Pages 4 0 R /Type /Catalog>>",
                ]
            )
        }

        @Test(arguments: [(ISO.`32000`.`2`.Page.Rotation.quarter, 90), (.half, 180), (.threeQuarters, 270)])
        func `a page is rotated by a quarter, a half or three quarters of a turn`(
            rotation: ISO.`32000`.`2`.Page.Rotation,
            degrees: Int
        ) throws {
            let str = try Self.text(ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(rotation: rotation)]))
            #expect(str.contains("/Rotate \(degrees) "))
        }

        @Test
        func `an image writes its colour space, its filter and its mask`() throws {
            let images = [
                Self.image(.deviceGray, .flateDecode, softMask: [Byte(bitPattern: 0x42)]),
                Self.image(.deviceRGB, .dctDecode),
                Self.image(.deviceCMYK, .dctDecode),
            ]
            var resources = ISO.`32000`.`2`.Resources()
            for image in images { resources.addImage(image) }
            let page = ISO.`32000`.`2`.Page(mediaBox: Self.square(1), resources: resources)
            let objects = try Self.objects(ISO.`32000`.`2`.Document(pages: [page]))
            #expect(
                Set(objects.prefix(4)) == [
                    "<< /BitsPerComponent 8 /ColorSpace /DeviceCMYK /Filter /DCTDecode /Height 2 /Length 1 /Subtype /Image /Type /XObject /Width 3>>\nstream\nA\nendstream",
                    "<< /BitsPerComponent 8 /ColorSpace /DeviceGray /Filter /FlateDecode /Height 2 /Length 1 /SMask 2 0 R /Subtype /Image /Type /XObject /Width 3>>\nstream\nA\nendstream",
                    "<< /BitsPerComponent 8 /ColorSpace /DeviceGray /Filter /FlateDecode /Height 2 /Length 1 /Subtype /Image /Type /XObject /Width 3>>\nstream\nB\nendstream",
                    "<< /BitsPerComponent 8 /ColorSpace /DeviceRGB /Filter /DCTDecode /Height 2 /Length 1 /Subtype /Image /Type /XObject /Width 3>>\nstream\nA\nendstream",
                ]
            )
        }

        @Test
        func `an image drawn in the content but absent from the resources is still written`() throws {
            let image = Self.image(.deviceRGB, .dctDecode)
            let content = ISO.`32000`.`2`.Content.Stream { $0.drawImage(image, in: Self.square(1)) }
            let page = ISO.`32000`.`2`.Page(mediaBox: Self.square(1), content: content)
            let objects = try Self.objects(ISO.`32000`.`2`.Document(pages: [page]))
            #expect(
                objects[2]
                    == """
                    << /Contents 2 0 R /MediaBox [0 0 1 1] /Parent 3 0 R /Resources << \
                    /ProcSet [/PDF /Text /ImageC /ImageB] /XObject << /\(image.resourceName.rawValue) 1 0 R>>>> /Type /Page>>
                    """
            )
        }

        @Test
        func `an outline without items is no outline`() throws {
            let objects = try Self.objects(ISO.`32000`.`2`.Document(outline: ISO.`32000`.`2`.Outline.Root()))
            #expect(objects == ["<< /Count 0 /Kids [] /Type /Pages>>", "<< /Pages 1 0 R /Type /Catalog>>"])
        }

        @Test
        func `the streams of an embedded font are stored compressed only where that is shorter`() throws {
            let bytes = try `ISO.32000.2.Writer Tests`.latoRegular()
            var resources = ISO.`32000`.`2`.Resources()
            resources.addFont(try ISO.`32000`.`2`.Font(data: bytes, resourceName: try ISO.`32000`.`2`.COS.Name("CF1")))
            let document = ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(mediaBox: Self.square(1), resources: resources)])
            let shorter = ISO.`32000`.`2`.StreamCompression { input, output in output.append(contentsOf: input.prefix(1)) }
            let equal = ISO.`32000`.`2`.StreamCompression { input, output in output.append(contentsOf: input) }
            let compressed = try Self.objects(document, compression: shorter)
            #expect(compressed.filter { $0.contains("/Filter /FlateDecode /Length 1") }.count == 3)
            #expect(try Self.objects(document, compression: equal).allSatisfy { !$0.contains("/Filter") })
        }

        @Test
        func `the symbolic standard fonts state no encoding`() throws {
            var resources = ISO.`32000`.`2`.Resources()
            for font in [ISO.`32000`.`2`.Font.helvetica, .symbol, .zapfDingbats] { resources.addFont(font) }
            let page = ISO.`32000`.`2`.Page(mediaBox: Self.square(1), resources: resources)
            let objects = try Self.objects(ISO.`32000`.`2`.Document(pages: [page]))
            #expect(
                Set(objects.prefix(3)) == [
                    "<< /BaseFont /Helvetica /Encoding /WinAnsiEncoding /Subtype /Type1 /Type /Font>>",
                    "<< /BaseFont /Symbol /Subtype /Type1 /Type /Font>>",
                    "<< /BaseFont /ZapfDingbats /Subtype /Type1 /Type /Font>>",
                ]
            )
        }

        @Test
        func `a stream is stored compressed only where that is shorter`() throws {
            let data = [0x41, 0x42].map { (value: UInt8) in Byte(bitPattern: value) }
            let page = ISO.`32000`.`2`.Page(mediaBox: Self.square(1), content: ISO.`32000`.`2`.Content.Stream(data: data))
            let shorter = ISO.`32000`.`2`.StreamCompression { input, output in output.append(contentsOf: input.prefix(1)) }
            let equal = ISO.`32000`.`2`.StreamCompression { input, output in output.append(contentsOf: input.reversed()) }
            #expect(
                try Self.objects(ISO.`32000`.`2`.Document(pages: [page]), compression: shorter).first
                    == "<< /Filter /FlateDecode /Length 1>>\nstream\nA\nendstream"
            )
            #expect(
                try Self.objects(ISO.`32000`.`2`.Document(pages: [page]), compression: equal).first
                    == "<< /Length 2>>\nstream\nAB\nendstream"
            )
        }

        @Test
        func `an empty document is a page tree, a catalogue and their offsets`() throws {
            let written = try [Byte](ISO.`32000`.`2`.Document()).map(\.underlying)
            #expect(Array(written.prefix(19)) == Array("%PDF-1.7\n%\u{E2}\u{E3}\u{CF}\u{D3}\n".utf8))
            let text = String(decoding: written.dropFirst(19), as: UTF8.self)
            #expect(
                text == """
                    1 0 obj
                    << /Count 0 /Kids [] /Type /Pages>>
                    endobj
                    2 0 obj
                    << /Pages 1 0 R /Type /Catalog>>
                    endobj
                    xref
                    0 3
                    0000000000 65535 f\u{20}
                    0000000019 00000 n\u{20}
                    0000000070 00000 n\u{20}
                    trailer
                    << /Root 2 0 R /Size 3>>
                    startxref
                    118
                    %%EOF

                    """
            )
        }
    }
}

extension String {
    fileprivate func components(from start: String, to end: String) -> [String] {
        var found: [String] = []
        var rest = self[...]
        while let head = rest.firstRange(of: start), let tail = rest[head.upperBound...].firstRange(of: end) {
            found.append(String(rest[head.upperBound..<tail.lowerBound]))
            rest = rest[tail.upperBound...]
        }
        return found
    }
}
