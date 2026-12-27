public import Byte
import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import IETF_RFC_3986
import IETF_RFC_4648
import IETF_RFC_5646
public import ISO
import ISO_14496_22
public import ISO_32000_2
import ISO_32000_2_Character_sets_and_encodings
import ISO_32000_2_Graphics
import ISO_32000_2_Syntax
import ISO_32000_2_Terms_and_definitions
import ISO_32000_2_Text
import Ordinal
import Ownership
import Standard_Library_Extensions

extension ISO.`32000`.`2` {

    public struct Writer: Sendable {

        public var compression: StreamCompression?

        public init(compression: StreamCompression? = nil) {
            self.compression = compression
        }
    }
}

extension ISO.`32000`.`2`.Writer {

    public mutating func write<Buffer: RangeReplaceableCollection>(
        _ document: ISO.`32000`.`2`.Document,
        into buffer: inout Buffer
    ) throws(Error) where Buffer.Element == Byte {
        var state = State(origin: buffer.count)

        writeHeader(document.version, into: &buffer)

        buffer.append(contentsOf: "%\u{E2}\u{E3}\u{CF}\u{D3}\n".utf8.lazy.map(Byte.init(bitPattern:)))

        let pageResources = document.pages.map(Self.resources(of:))

        var allFonts: [ISO.`32000`.`2`.COS.Name: ISO.`32000`.`2`.Font] = [:]
        for resources in pageResources {
            for (name, font) in resources.fonts {
                allFonts[name] = font
            }
        }

        var allGlyphs: [ISO.`32000`.`2`.COS.Name: Set<UInt16>] = [:]
        for page in document.pages {
            for content in page.contents {
                for (name, glyphs) in content.glyphsUsed {
                    allGlyphs[name, default: []].formUnion(glyphs)
                }
            }
        }

        var allImages: [ISO.`32000`.`2`.COS.Name: ISO.`32000`.`2`.Image] = [:]
        for resources in pageResources {
            for (name, image) in resources.xObjects {
                allImages[name] = image
            }
        }

        var fontRefs: [ISO.`32000`.`2`.COS.Name: ISO.`32000`.`2`.COS.IndirectReference] = [:]
        for (name, font) in allFonts.sorted(by: { $0.key < $1.key }) {
            if let embedded = font.embeddedSource {

                let fontRef = writeEmbeddedCompositeFont(
                    font: font,
                    embedded: embedded,
                    glyphs: allGlyphs[name] ?? [],
                    state: &state,
                    into: &buffer
                )
                fontRefs[name] = fontRef
            } else {

                let reference = state.nextReference()
                fontRefs[name] = reference

                var fontDict = ISO.`32000`.`2`.COS.Dictionary()
                fontDict[.type] = .name(.font)
                fontDict[.subtype] = .name(.type1)
                fontDict[.baseFont] = .name(font.baseFontName)

                if font.family != .zapfDingbats && font.family != .symbol {
                    fontDict[.encoding] = .name(.winAnsiEncoding)
                }

                write(.dictionary(fontDict), as: reference, state: &state, into: &buffer)
            }
        }

        var imageRefs: [ISO.`32000`.`2`.COS.Name: ISO.`32000`.`2`.COS.IndirectReference] = [:]
        for (name, image) in allImages.sorted(by: { $0.key < $1.key }) {
            let reference = state.nextReference()
            imageRefs[name] = reference

            var imageDict = ISO.`32000`.`2`.COS.Dictionary()
            imageDict[.type] = .name(.xObject)
            imageDict[.subtype] = .name(.image)
            imageDict[.width] = .integer(Int64(image.pixelWidth))
            imageDict[.height] = .integer(Int64(image.pixelHeight))
            imageDict[.bitsPerComponent] = .integer(Int64(image.bitsPerComponent))

            switch image.colorSpace {
            case .deviceGray:
                imageDict[.colorSpace] = .name(.deviceGray)

            case .deviceRGB:
                imageDict[.colorSpace] = .name(.deviceRGB)

            case .deviceCMYK:
                imageDict[.colorSpace] = .name(.deviceCMYK)
            }

            switch image.filter {
            case .dctDecode:
                imageDict[.filter] = .name(.dctDecode)

            case .flateDecode:
                imageDict[.filter] = .name(.flateDecode)
            }

            if let softMask = image.softMask {
                let maskRef = state.nextReference()
                imageDict[.sMask] = .reference(maskRef)

                var maskDict = ISO.`32000`.`2`.COS.Dictionary()
                maskDict[.type] = .name(.xObject)
                maskDict[.subtype] = .name(.image)
                maskDict[.width] = .integer(Int64(image.pixelWidth))
                maskDict[.height] = .integer(Int64(image.pixelHeight))
                maskDict[.colorSpace] = .name(.deviceGray)
                maskDict[.bitsPerComponent] = .integer(8)
                maskDict[.filter] = .name(.flateDecode)

                let maskStream = ISO.`32000`.`2`.COS.Stream(dictionary: maskDict, data: softMask)
                write(.stream(maskStream), as: maskRef, state: &state, into: &buffer)
            }

            let stream = ISO.`32000`.`2`.COS.Stream(dictionary: imageDict, data: image.data)
            write(.stream(stream), as: reference, state: &state, into: &buffer)
        }

        var contentRefs: [[ISO.`32000`.`2`.COS.IndirectReference]] = []
        contentRefs.reserveCapacity(document.pages.count)
        for page in document.pages {
            var pageContentRefs: [ISO.`32000`.`2`.COS.IndirectReference] = []
            pageContentRefs.reserveCapacity(page.contents.count)
            for content in page.contents {
                let reference = state.nextReference()
                pageContentRefs.append(reference)

                var streamData = content.data
                var streamDict = ISO.`32000`.`2`.COS.Dictionary()

                if let compress = compression {
                    var compressed: [Byte] = []
                    compress.compress(streamData, into: &compressed)
                    if compressed.count < streamData.count {
                        streamData = compressed
                        streamDict[.filter] = .name(.flateDecode)
                    }
                }

                let stream = ISO.`32000`.`2`.COS.Stream(dictionary: streamDict, data: streamData)
                write(.stream(stream), as: reference, state: &state, into: &buffer)
            }
            contentRefs.append(pageContentRefs)
        }

        let pagesRef = state.nextReference()

        var pageRefs: [ISO.`32000`.`2`.COS.IndirectReference] = []
        pageRefs.reserveCapacity(document.pages.count)
        for _ in document.pages {
            let reference = state.nextReference()
            pageRefs.append(reference)
        }

        var annotRefs: [[ISO.`32000`.`2`.COS.IndirectReference]] = []
        annotRefs.reserveCapacity(document.pages.count)
        for page in document.pages {
            var pageAnnotRefs: [ISO.`32000`.`2`.COS.IndirectReference] = []
            pageAnnotRefs.reserveCapacity(page.annotations.count)
            for annotation in page.annotations {
                let reference = state.nextReference()
                pageAnnotRefs.append(reference)

                var annotDict = ISO.`32000`.`2`.COS.Dictionary()
                annotDict[.type] = .name(.annot)
                annotDict[.subtype] = try .name(ISO.`32000`.`2`.COS.Name(of: annotation.subtype))
                annotDict[.rect] = ISO.`32000`.`2`.COS.Object(annotation.rect)

                if let contents = annotation.contents {
                    annotDict[.contents] = .string(ISO.`32000`.`2`.COS.StringValue(contents))
                }
                if let name = annotation.name {
                    annotDict[.nm] = .string(ISO.`32000`.`2`.COS.StringValue(name))
                }
                if let modificationDate = annotation.modificationDate {
                    annotDict[.m] = .string(ISO.`32000`.`2`.COS.StringValue(modificationDate.description))
                }
                if !annotation.flags.isEmpty {
                    annotDict[.f] = .integer(annotation.flags.integer)
                }

                if let border = annotation.border {
                    var entries: [ISO.`32000`.`2`.COS.Object] = [
                        .real(border.horizontalRadius),
                        .real(border.verticalRadius),
                        .real(border.width),
                    ]
                    if let dashArray = border.dashArray {
                        entries.append(.array(dashArray.map { .real($0) }))
                    }
                    annotDict[.border] = .array(entries)
                }

                if let color = annotation.color {
                    annotDict[.c] = Self.object(color)
                }
                if let structParent = annotation.structParent {
                    annotDict[.structParent] = .integer(Int64(structParent))
                }
                if let strokeOpacity = annotation.strokeOpacity {
                    annotDict[.strokingAlpha] = .real(strokeOpacity)
                }
                if let fillOpacity = annotation.fillOpacity {
                    annotDict[.nonStrokingAlpha] = .real(fillOpacity)
                }
                if let blendMode = annotation.blendMode {
                    annotDict[.bm] = try .name(ISO.`32000`.`2`.COS.Name(of: blendMode))
                }
                if let language = annotation.language {
                    annotDict[.lang] = .string(ISO.`32000`.`2`.COS.StringValue(language.value))
                }
                if let appearance = annotation.appearance {
                    annotDict[.ap] = try writeAppearance(
                        appearance,
                        rect: annotation.rect,
                        state: &state,
                        into: &buffer
                    )
                }
                if let appearanceState = annotation.appearanceState {
                    annotDict[.appearanceState] = try .name(ISO.`32000`.`2`.COS.Name(given: appearanceState))
                }

                switch annotation.content {
                case .link(let link):
                    switch link.target {
                    case .uri(let uri):

                        var actionDict = ISO.`32000`.`2`.COS.Dictionary()
                        actionDict[.s] = .name(.uri)
                        actionDict[.uri] = .string(ISO.`32000`.`2`.COS.StringValue(uri.value))
                        annotDict[.a] = .dictionary(actionDict)

                    case .destination(let dest):

                        annotDict[.dest] = try serializeDestination(dest, pageRefs: pageRefs)
                    }

                    if link.highlightMode != .invert {
                        annotDict[.h] = try .name(ISO.`32000`.`2`.COS.Name(of: link.highlightMode))
                    }
                    if let quadPoints = link.quadPoints {
                        annotDict[.quadPoints] = .array(
                            quadPoints.flatMap { quadrilateral in
                                quadrilateral.vertexArray.flatMap { point -> [ISO.`32000`.`2`.COS.Object] in
                                    [.real(point[0]), .real(point[1])]
                                }
                            }
                        )
                    }

                default:

                    throw .unsupportedAnnotation(annotation.subtype)
                }

                write(.dictionary(annotDict), as: reference, state: &state, into: &buffer)
            }
            annotRefs.append(pageAnnotRefs)
        }

        for ((page, resources), (pageRef, (contents, annotations))) in zip(
            zip(document.pages, pageResources),
            zip(pageRefs, zip(contentRefs, annotRefs))
        ) {
            var pageDict = ISO.`32000`.`2`.COS.Dictionary()
            pageDict[.type] = .name(.page)
            pageDict[.parent] = .reference(pagesRef)
            pageDict[.mediaBox] = ISO.`32000`.`2`.COS.Object(page.mediaBox)

            if let cropBox = page.cropBox {
                pageDict[.cropBox] = ISO.`32000`.`2`.COS.Object(cropBox)
            }

            if let bleedBox = page.bleedBox {
                pageDict[.bleedBox] = ISO.`32000`.`2`.COS.Object(bleedBox)
            }

            if let trimBox = page.trimBox {
                pageDict[.trimBox] = ISO.`32000`.`2`.COS.Object(trimBox)
            }

            if let artBox = page.artBox {
                pageDict[.artBox] = ISO.`32000`.`2`.COS.Object(artBox)
            }

            if let rotation = page.rotation, rotation.underlying != 0 {
                pageDict[.rotate] = .integer(Int64(rotation.underlying))
            }

            if contents.count > 1 {
                pageDict[.contents] = .array(contents.map { .reference($0) })
            } else if let content = contents.first {
                pageDict[.contents] = .reference(content)
            }

            if !annotations.isEmpty {
                pageDict[.annots] = .array(annotations.map { .reference($0) })
            }

            var resourcesDict = ISO.`32000`.`2`.COS.Dictionary()

            if !resources.fonts.isEmpty {
                var fontResourceDict = ISO.`32000`.`2`.COS.Dictionary()
                for name in resources.fonts.keys
                    .sorted()
                {
                    if let ref = fontRefs[name] {
                        fontResourceDict[name] = .reference(ref)
                    }
                }
                resourcesDict[.font] = .dictionary(fontResourceDict)
            }

            if !resources.xObjects.isEmpty {
                var xObjectDict = ISO.`32000`.`2`.COS.Dictionary()
                for name in resources.xObjects.keys
                    .sorted()
                {
                    if let ref = imageRefs[name] {
                        xObjectDict[name] = .reference(ref)
                    }
                }
                resourcesDict[.xObject] = .dictionary(xObjectDict)
            }

            var procSetArray: [ISO.`32000`.`2`.COS.Object] = [.name(.pdf), .name(.text)]
            if !resources.xObjects.isEmpty {
                procSetArray.append(ISO.`32000`.`2`.COS.Object.name(.imagec))
                procSetArray.append(ISO.`32000`.`2`.COS.Object.name(.imageb))
            }
            resourcesDict[.procSet] = .array(procSetArray)

            pageDict[.resources] = .dictionary(resourcesDict)

            write(.dictionary(pageDict), as: pageRef, state: &state, into: &buffer)
        }

        var pagesDict = ISO.`32000`.`2`.COS.Dictionary()
        pagesDict[.type] = .name(.pages)
        pagesDict[.kids] = .array(pageRefs.map { .reference($0) })
        pagesDict[.count] = .integer(Int64(document.pages.count))

        write(.dictionary(pagesDict), as: pagesRef, state: &state, into: &buffer)

        var outlineRef: ISO.`32000`.`2`.COS.IndirectReference?
        if let outline = document.outline, !outline.isEmpty {
            outlineRef = try writeOutline(outline, pageRefs: pageRefs, state: &state, into: &buffer)
        }

        let catalogRef = state.nextReference()
        var catalogDict = ISO.`32000`.`2`.COS.Dictionary()
        catalogDict[.type] = .name(.catalog)
        catalogDict[.pages] = .reference(pagesRef)

        if let outlineRef {
            catalogDict[.outlines] = .reference(outlineRef)
        }

        if let viewer = document.viewer, viewer != .default {
            catalogDict[.viewerPreferences] = try .dictionary(viewerPreferences(viewer))
        }

        write(.dictionary(catalogDict), as: catalogRef, state: &state, into: &buffer)

        var infoRef: ISO.`32000`.`2`.COS.IndirectReference?
        if let info = document.info {
            let reference = state.nextReference()
            infoRef = reference

            var infoDict = ISO.`32000`.`2`.COS.Dictionary()
            if let title = info.title {
                infoDict[.title] = .string(ISO.`32000`.`2`.COS.StringValue(title))
            }
            if let author = info.author {
                infoDict[.author] = .string(ISO.`32000`.`2`.COS.StringValue(author))
            }
            if let subject = info.subject {
                infoDict[.subject] = .string(ISO.`32000`.`2`.COS.StringValue(subject))
            }
            if let keywords = info.keywords {
                infoDict[.keywords] = .string(ISO.`32000`.`2`.COS.StringValue(keywords))
            }
            if let creator = info.creator {
                infoDict[.creator] = .string(ISO.`32000`.`2`.COS.StringValue(creator))
            }
            if let producer = info.producer {
                infoDict[.producer] = .string(ISO.`32000`.`2`.COS.StringValue(producer))
            }
            if let date = info.creationDate {
                infoDict[.creationDate] = .string(ISO.`32000`.`2`.COS.StringValue(date.description))
            }
            if let date = info.modificationDate {
                infoDict[.modDate] = .string(ISO.`32000`.`2`.COS.StringValue(date.description))
            }

            write(.dictionary(infoDict), as: reference, state: &state, into: &buffer)
        }

        let xrefOffset = state.offset(of: buffer.count)
        writeXref(state: state, into: &buffer)

        writeTrailer(
            size: state.objectCount + 1,
            rootRef: catalogRef,
            infoRef: infoRef,
            xrefOffset: xrefOffset,
            into: &buffer
        )
    }

    public mutating func write(_ document: ISO.`32000`.`2`.Document) throws(Error) -> [Byte] {
        var buffer: [Byte] = []
        try write(document, into: &buffer)
        return buffer
    }

    private func writeHeader<Buffer: RangeReplaceableCollection>(
        _ version: ISO.`32000`.`2`.Version,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: "\(version.header)\n".utf8.lazy.map(Byte.init(bitPattern:)))
    }

    private func write<Buffer: RangeReplaceableCollection>(
        _ object: ISO.`32000`.`2`.COS.Object,
        as reference: ISO.`32000`.`2`.COS.IndirectReference,
        state: inout State,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        state.offsets[reference.objectNumber] = state.offset(of: buffer.count)
        buffer.append(contentsOf: "\(reference.objectNumber) 0 obj\n".utf8.lazy.map(Byte.init(bitPattern:)))
        ISO.`32000`.`2`.COS.serialize(object, into: &buffer)
        buffer.append(contentsOf: "\nendobj\n".utf8.lazy.map(Byte.init(bitPattern:)))
    }

    private func writeXref<Buffer: RangeReplaceableCollection>(
        state: State,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: "xref\n".utf8.lazy.map(Byte.init(bitPattern:)))
        buffer.append(contentsOf: "0 \(state.objectCount + 1)\n".utf8.lazy.map(Byte.init(bitPattern:)))

        buffer.append(contentsOf: "0000000000 65535 f \n".utf8.lazy.map(Byte.init(bitPattern:)))

        for index in 0..<state.objectCount {
            var offset = 0
            if let written = state.offsets[index + 1] { offset = written }
            var offsetStr = Swift::String(offset)
            while offsetStr.count < 10 {
                offsetStr = "0" + offsetStr
            }
            let entry = "\(offsetStr) 00000 n \n"
            buffer.append(contentsOf: entry.utf8.lazy.map(Byte.init(bitPattern:)))
        }
    }

    private func writeOutline<Buffer: RangeReplaceableCollection>(
        _ outline: ISO.`32000`.`2`.Outline.Root,
        pageRefs: [ISO.`32000`.`2`.COS.IndirectReference],
        state: inout State,
        into buffer: inout Buffer
    ) throws(Error) -> ISO.`32000`.`2`.COS.IndirectReference where Buffer.Element == Byte {

        let outlineRef = state.nextReference()

        func numbered(_ items: [ISO.`32000`.`2`.Outline.Item]) -> [Entry] {
            items.map { item in
                let reference = state.nextReference()
                return Entry(reference: reference, item: item, children: numbered(item.children))
            }
        }
        let entries = numbered(outline.items)

        var outlineDict = ISO.`32000`.`2`.COS.Dictionary()
        outlineDict[.type] = .name(.outlines)

        if let first = entries.first, let last = entries.last {
            outlineDict[.first] = .reference(first.reference)
            outlineDict[.last] = .reference(last.reference)
        }

        outlineDict[.count] = .integer(Int64(outline.count))

        write(.dictionary(outlineDict), as: outlineRef, state: &state, into: &buffer)

        try write(entries, parent: outlineRef, pageRefs: pageRefs, state: &state, into: &buffer)

        return outlineRef
    }

    private func write<Buffer: RangeReplaceableCollection>(
        _ entries: [Entry],
        parent: ISO.`32000`.`2`.COS.IndirectReference,
        pageRefs: [ISO.`32000`.`2`.COS.IndirectReference],
        state: inout State,
        into buffer: inout Buffer
    ) throws(Error) where Buffer.Element == Byte {
        var previous: ISO.`32000`.`2`.COS.IndirectReference?
        var following = entries[...]
        while let entry = following.popFirst() {
            var itemDict = ISO.`32000`.`2`.COS.Dictionary()
            itemDict[.title] = .string(ISO.`32000`.`2`.COS.StringValue(entry.item.title))
            itemDict[.parent] = .reference(parent)

            if let previous {
                itemDict[.prev] = .reference(previous)
            }
            if let next = following.first {
                itemDict[.next] = .reference(next.reference)
            }
            if let first = entry.children.first, let last = entry.children.last {
                itemDict[.first] = .reference(first.reference)
                itemDict[.last] = .reference(last.reference)
            }

            if !entry.item.children.isEmpty {
                let descendantCount = entry.item.children.reduce(0) { $0 + $1.visibleDescendantCount }
                let countValue = entry.item.isOpen ? descendantCount : -descendantCount
                itemDict[.count] = .integer(Int64(countValue))
            }

            if let target = entry.item.target {
                switch target {
                case .destination(let destination):
                    itemDict[.dest] = try serializeDestination(destination, pageRefs: pageRefs)

                case .uri(let action):
                    var actionDict = ISO.`32000`.`2`.COS.Dictionary()
                    actionDict[.s] = .name(.uri)
                    actionDict[.uri] = .string(ISO.`32000`.`2`.COS.StringValue(action.uri.value))
                    if action.isMap {
                        actionDict[.isMap] = .boolean(true)
                    }
                    itemDict[.a] = .dictionary(actionDict)

                case .named(let action):
                    var actionDict = ISO.`32000`.`2`.COS.Dictionary()
                    actionDict[.s] = .name(.named)
                    actionDict[.n] = try .name(ISO.`32000`.`2`.COS.Name(of: action.name))
                    itemDict[.a] = .dictionary(actionDict)

                case .javaScript(let action):
                    var actionDict = ISO.`32000`.`2`.COS.Dictionary()
                    actionDict[.s] = .name(.javaScript)
                    actionDict[.js] = .string(ISO.`32000`.`2`.COS.StringValue(action.script))
                    itemDict[.a] = .dictionary(actionDict)
                }
            }

            if let color = entry.item.color {
                itemDict[.c] = .array([.real(color.r), .real(color.g), .real(color.b)])
            }

            if !entry.item.flags.isEmpty {
                itemDict[.f] = .integer(entry.item.flags.integer)
            }

            write(.dictionary(itemDict), as: entry.reference, state: &state, into: &buffer)
            try write(entry.children, parent: entry.reference, pageRefs: pageRefs, state: &state, into: &buffer)
            previous = entry.reference
        }
    }

    private static func resources(of page: ISO.`32000`.`2`.Page) -> ISO.`32000`.`2`.Resources {
        var resources = page.resources
        for content in page.contents {
            for font in content.fontsUsed where resources.fonts[font.resourceName] == nil {
                resources.addFont(font)
            }
            for image in content.imagesUsed where resources.xObjects[image.resourceName] == nil {
                resources.addImage(image)
            }
        }
        return resources
    }

    private func viewerPreferences(_ viewer: ISO.`32000`.`2`.Viewer) throws(Error) -> ISO.`32000`.`2`.COS.Dictionary {
        let defaults = ISO.`32000`.`2`.Viewer.default
        var dict = ISO.`32000`.`2`.COS.Dictionary()
        let flags: [(ISO.`32000`.`2`.COS.Name, Bool, Bool)] = [
            (.hideToolbar, viewer.hideToolbar, defaults.hideToolbar),
            (.hideMenubar, viewer.hideMenubar, defaults.hideMenubar),
            (.hideWindowUI, viewer.hideWindowUI, defaults.hideWindowUI),
            (.fitWindow, viewer.fitWindow, defaults.fitWindow),
            (.centerWindow, viewer.centerWindow, defaults.centerWindow),
            (.displayDocTitle, viewer.displayDocTitle, defaults.displayDocTitle),
        ]
        for (key, value, fallback) in flags where value != fallback {
            dict[key] = .boolean(value)
        }
        func put<Value: RawRepresentable & Equatable>(_ key: ISO.`32000`.`2`.COS.Name, _ value: Value, _ fallback: Value) throws(Error)
        where Value.RawValue == String {
            if value != fallback {
                dict[key] = try .name(ISO.`32000`.`2`.COS.Name(of: value))
            }
        }
        try put(.nonFullScreenPageMode, viewer.nonFullScreenPageMode, defaults.nonFullScreenPageMode)
        try put(.direction, viewer.direction, defaults.direction)
        try put(.viewArea, viewer.view.area, defaults.view.area)
        try put(.viewClip, viewer.view.clip, defaults.view.clip)
        try put(.printArea, viewer.print.area, defaults.print.area)
        try put(.printClip, viewer.print.clip, defaults.print.clip)
        try put(.printScaling, viewer.print.scaling, defaults.print.scaling)
        if let duplex = viewer.print.duplex {
            dict[.duplex] = try .name(ISO.`32000`.`2`.COS.Name(of: duplex))
        }
        if let pickTray = viewer.print.pickTrayByPDFSize {
            dict[.pickTrayByPDFSize] = .boolean(pickTray)
        }
        if let ranges = viewer.print.pageRange, !ranges.isEmpty {
            dict[.printPageRange] = .array(
                ranges.flatMap { [.integer(Int64($0.first)), .integer(Int64($0.last))] }
            )
        }
        if let copies = viewer.print.numCopies {
            dict[.numCopies] = .integer(Int64(copies))
        }
        if !viewer.enforce.isEmpty {
            dict[.enforce] = try .array(
                viewer.enforce.map { setting throws(Error) in try .name(ISO.`32000`.`2`.COS.Name(of: setting)) }
            )
        }
        return dict
    }

    private static func reference(
        toPage index: Int,
        in pageRefs: [ISO.`32000`.`2`.COS.IndirectReference]
    ) throws(Error) -> ISO.`32000`.`2`.COS.IndirectReference {
        guard pageRefs.indices.contains(index) else {
            throw .pageOutOfRange(index: index, pageCount: pageRefs.count)
        }
        return pageRefs[index]
    }

    private static func object(_ color: ISO.`32000`.`2`.Annotation.Color) -> ISO.`32000`.`2`.COS.Object {
        switch color {
        case .transparent:
            return .array([])

        case .gray(let gray):
            return .array([.real(gray)])

        case .rgb(let red, let green, let blue):
            return .array([.real(red), .real(green), .real(blue)])

        case .cmyk(let cyan, let magenta, let yellow, let black):
            return .array([.real(cyan), .real(magenta), .real(yellow), .real(black)])
        }
    }

    private func writeAppearance<Buffer: RangeReplaceableCollection>(
        _ appearance: ISO.`32000`.`2`.InteractiveFeatures.Annotations.Appearance,
        rect: ISO.`32000`.`2`.UserSpace.Rectangle,
        state: inout State,
        into buffer: inout Buffer
    ) throws(Error) -> ISO.`32000`.`2`.COS.Object where Buffer.Element == Byte {
        var dictionary = ISO.`32000`.`2`.COS.Dictionary()
        dictionary[.n] = try writeAppearance(appearance.normal, rect: rect, state: &state, into: &buffer)
        if let rollover = appearance.rollover {
            dictionary[.r] = try writeAppearance(rollover, rect: rect, state: &state, into: &buffer)
        }
        if let down = appearance.down {
            dictionary[.d] = try writeAppearance(down, rect: rect, state: &state, into: &buffer)
        }
        return .dictionary(dictionary)
    }

    private func writeAppearance<Buffer: RangeReplaceableCollection>(
        _ entry: ISO.`32000`.`2`.InteractiveFeatures.Annotations.Appearance.Entry,
        rect: ISO.`32000`.`2`.UserSpace.Rectangle,
        state: inout State,
        into buffer: inout Buffer
    ) throws(Error) -> ISO.`32000`.`2`.COS.Object where Buffer.Element == Byte {
        switch entry {
        case .stream(let content):
            return writeAppearanceStream(content, rect: rect, state: &state, into: &buffer)

        case .subdictionary(let streams):
            var dictionary = ISO.`32000`.`2`.COS.Dictionary()
            for (key, content) in streams.sorted(by: { $0.key < $1.key }) {
                let name = try ISO.`32000`.`2`.COS.Name(given: key)
                dictionary[name] = writeAppearanceStream(
                    content,
                    rect: rect,
                    state: &state,
                    into: &buffer
                )
            }
            return .dictionary(dictionary)
        }
    }

    private func writeAppearanceStream<Buffer: RangeReplaceableCollection>(
        _ content: String,
        rect: ISO.`32000`.`2`.UserSpace.Rectangle,
        state: inout State,
        into buffer: inout Buffer
    ) -> ISO.`32000`.`2`.COS.Object where Buffer.Element == Byte {
        let reference = state.nextReference()

        var dictionary = ISO.`32000`.`2`.COS.Dictionary()
        dictionary[.type] = .name(.xObject)
        dictionary[.subtype] = .name(.form)
        dictionary[.bBox] = .array([
            .real(0),
            .real(0),
            .real(rect.urx.underlying - rect.llx.underlying),
            .real(rect.ury.underlying - rect.lly.underlying),
        ])

        let stream = ISO.`32000`.`2`.COS.Stream(
            dictionary: dictionary,
            data: content.utf8.map(Byte.init(bitPattern:))
        )
        write(.stream(stream), as: reference, state: &state, into: &buffer)
        return .reference(reference)
    }

    private func serializeDestination(
        _ dest: ISO.`32000`.`2`.Destination,
        pageRefs: [ISO.`32000`.`2`.COS.IndirectReference]
    ) throws(Error) -> ISO.`32000`.`2`.COS.Object {
        switch dest {
        case .xyz(let page, let left, let top, let zoom):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([
                .reference(pageRef),
                .name(.xyz),
                left.map { .real($0.underlying) } ?? .null,
                top.map { .real($0.underlying) } ?? .null,
                zoom.map { .real($0) } ?? .null,
            ])

        case .fit(let page):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([.reference(pageRef), .name(.fit)])

        case .fitH(let page, let top):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([
                .reference(pageRef),
                .name(.fitH),
                top.map { .real($0.underlying) } ?? .null,
            ])

        case .fitV(let page, let left):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([
                .reference(pageRef),
                .name(.fitV),
                left.map { .real($0.underlying) } ?? .null,
            ])

        case .fitR(let page, let left, let bottom, let right, let top):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([
                .reference(pageRef),
                .name(.fitR),
                .real(left.underlying),
                .real(bottom.underlying),
                .real(right.underlying),
                .real(top.underlying),
            ])

        case .fitB(let page):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([.reference(pageRef), .name(.fitB)])

        case .fitBH(let page, let top):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([
                .reference(pageRef),
                .name(.fitBH),
                top.map { .real($0.underlying) } ?? .null,
            ])

        case .fitBV(let page, let left):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([
                .reference(pageRef),
                .name(.fitBV),
                left.map { .real($0.underlying) } ?? .null,
            ])

        case .named(let name):
            return .string(ISO.`32000`.`2`.COS.StringValue(name))
        }
    }

    private func writeTrailer<Buffer: RangeReplaceableCollection>(
        size: Int,
        rootRef: ISO.`32000`.`2`.COS.IndirectReference,
        infoRef: ISO.`32000`.`2`.COS.IndirectReference?,
        xrefOffset: Int,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: "trailer\n".utf8.lazy.map(Byte.init(bitPattern:)))

        var trailerDict = ISO.`32000`.`2`.COS.Dictionary()
        trailerDict[.size] = .integer(Int64(size))
        trailerDict[.root] = .reference(rootRef)

        if let info = infoRef {
            trailerDict[.info] = .reference(info)
        }

        ISO.`32000`.`2`.COS.Dictionary.serialize(trailerDict, into: &buffer)

        buffer.append(contentsOf: "\nstartxref\n".utf8.lazy.map(Byte.init(bitPattern:)))
        buffer.append(contentsOf: "\(xrefOffset)\n".utf8.lazy.map(Byte.init(bitPattern:)))
        buffer.append(contentsOf: "%%EOF\n".utf8.lazy.map(Byte.init(bitPattern:)))
    }

    private mutating func writeEmbeddedCompositeFont<Buffer: RangeReplaceableCollection>(
        font: ISO.`32000`.`2`.Font,
        embedded: ISO.`32000`.`2`.Font.Embedded,
        glyphs usedGlyphs: Set<UInt16>,
        state: inout State,
        into buffer: inout Buffer
    ) -> ISO.`32000`.`2`.COS.IndirectReference where Buffer.Element == Byte {

        var program = embedded.data
        var renumbering: [UInt16: UInt16]?
        let subsetter = ISO.`14496`.`22`.FontSubsetter(fontFile: embedded.fontFile)
        do throws(ISO.`14496`.`22`.FontSubsetter.SubsetError) {
            let subset = try subsetter.subset(glyphs: usedGlyphs)
            program = subset.data
            renumbering = subset.renumbering
        } catch {
        }

        func stream(
            _ data: [Byte],
            dictionary: ISO.`32000`.`2`.COS.Dictionary = ISO.`32000`.`2`.COS.Dictionary(),
            state: inout State,
            into buffer: inout Buffer
        ) -> ISO.`32000`.`2`.COS.IndirectReference {
            let reference = state.nextReference()
            var data = data
            var dictionary = dictionary
            if let compress = compression {
                var compressed: [Byte] = []
                compress.compress(data, into: &compressed)
                if compressed.count < data.count {
                    data = compressed
                    dictionary[.filter] = .name(.flateDecode)
                }
            }
            write(
                .stream(ISO.`32000`.`2`.COS.Stream(dictionary: dictionary, data: data)),
                as: reference,
                state: &state,
                into: &buffer
            )
            return reference
        }

        var fontFileDict = ISO.`32000`.`2`.COS.Dictionary()
        fontFileDict[.length1] = .integer(Int64(program.count))
        let fontFileRef = stream(program, dictionary: fontFileDict, state: &state, into: &buffer)

        let descriptorRef = state.nextReference()

        let descriptor = embedded.descriptor(fontName: font.baseFontName)
        var descriptorDict = ISO.`32000`.`2`.COS.Dictionary()
        descriptorDict[.type] = .name(.fontDescriptor)
        descriptorDict[.fontName] = .name(font.baseFontName)
        descriptorDict[.fontFlags] = .integer(descriptor.flags.integer)
        descriptorDict[.fontBBox] = .array([
            .integer(Int64(descriptor.fontBBox.llx)),
            .integer(Int64(descriptor.fontBBox.lly)),
            .integer(Int64(descriptor.fontBBox.urx)),
            .integer(Int64(descriptor.fontBBox.ury)),
        ])
        descriptorDict[.italicAngle] = .real(descriptor.italicAngle)
        descriptorDict[.ascent] = .integer(Int64(descriptor.ascent.underlying))
        descriptorDict[.descent] = .integer(Int64(descriptor.descent.underlying))
        descriptorDict[.capHeight] = .integer(Int64(descriptor.capHeight.underlying))
        descriptorDict[.stemV] = .integer(Int64(descriptor.stemV.underlying))
        descriptorDict[.fontFile2] = .reference(fontFileRef)

        write(.dictionary(descriptorDict), as: descriptorRef, state: &state, into: &buffer)

        let glyphs = usedGlyphs.sorted()

        var cidToGID: ISO.`32000`.`2`.COS.Object = .name(.identity)
        if let renumbering {
            let last = glyphs.last ?? 0
            var map: [Byte] = []
            map.reserveCapacity(2 * (Int(last) + 1))
            for glyph in 0...last {
                let new = renumbering[glyph] ?? 0
                map.append(Byte(UInt8(truncatingIfNeeded: new >> 8)))
                map.append(Byte(UInt8(truncatingIfNeeded: new)))
            }
            cidToGID = .reference(stream(map, state: &state, into: &buffer))
        }

        let unitsPerEm = Int64(embedded.metrics.unitsPerEm.count)
        var widths: [ISO.`32000`.`2`.COS.Object] = []
        widths.reserveCapacity(glyphs.count * 2)
        for glyph in glyphs {
            let advance = Int64(embedded.fontFile.hmtx.advanceWidth(for: glyph))
            widths.append(.integer(Int64(glyph)))
            widths.append(.array([.integer(advance * 1000 / unitsPerEm)]))
        }

        let cidFontRef = state.nextReference()
        var cidFontDict = ISO.`32000`.`2`.COS.Dictionary()
        cidFontDict[.type] = .name(.font)
        cidFontDict[.subtype] = .name(.cidFontType2)
        cidFontDict[.baseFont] = .name(font.baseFontName)
        var systemInfo = ISO.`32000`.`2`.COS.Dictionary()
        systemInfo[.registry] = .string(ISO.`32000`.`2`.COS.StringValue("Adobe"))
        systemInfo[.ordering] = .string(ISO.`32000`.`2`.COS.StringValue("Identity"))
        systemInfo[.supplement] = .integer(0)
        cidFontDict[.cidSystemInfo] = .dictionary(systemInfo)
        cidFontDict[.fontDescriptor] = .reference(descriptorRef)
        cidFontDict[.defaultWidth] = .integer(1000)
        cidFontDict[.cidWidths] = .array(widths)
        cidFontDict[.cidToGIDMap] = cidToGID
        write(.dictionary(cidFontDict), as: cidFontRef, state: &state, into: &buffer)

        let toUnicodeRef = stream(
            toUnicodeCMap(glyphs: usedGlyphs, embedded: embedded),
            state: &state,
            into: &buffer
        )

        let fontRef = state.nextReference()
        var fontDict = ISO.`32000`.`2`.COS.Dictionary()
        fontDict[.type] = .name(.font)
        fontDict[.subtype] = .name(.type0)
        fontDict[.baseFont] = .name(font.baseFontName)
        fontDict[.encoding] = .name(.identityH)
        fontDict[.descendantFonts] = .array([.reference(cidFontRef)])
        fontDict[.toUnicode] = .reference(toUnicodeRef)
        write(.dictionary(fontDict), as: fontRef, state: &state, into: &buffer)

        return fontRef
    }

    private func toUnicodeCMap(glyphs: Set<UInt16>, embedded: ISO.`32000`.`2`.Font.Embedded) -> [Byte] {
        var scalarOfGlyph: [UInt16: Unicode.Scalar] = [:]
        for (value, glyph) in embedded.fontFile.cmap.unicodeMapping where glyphs.contains(glyph) {
            guard let scalar = Unicode.Scalar(value) else { continue }
            if let known = scalarOfGlyph[glyph], known <= scalar { continue }
            scalarOfGlyph[glyph] = scalar
        }

        func hex(_ value: UInt16) -> String {
            String(String(0x1_0000 | UInt32(value), radix: 16, uppercase: true).dropFirst())
        }

        var cmap = ""
        cmap += "/CIDInit /ProcSet findresource begin\n"
        cmap += "12 dict begin\n"
        cmap += "begincmap\n"
        cmap += "/CIDSystemInfo << /Registry (Adobe) /Ordering (UCS) /Supplement 0 >> def\n"
        cmap += "/CMapName /Adobe-Identity-UCS def\n"
        cmap += "/CMapType 2 def\n"
        cmap += "1 begincodespacerange\n"
        cmap += "<0000> <FFFF>\n"
        cmap += "endcodespacerange\n"

        let mappings = scalarOfGlyph.sorted(by: { $0.key < $1.key })
        var rest = mappings[...]
        while !rest.isEmpty {
            let group = rest.prefix(Self.maxEntriesPerBFCharGroup)
            rest = rest.dropFirst(Self.maxEntriesPerBFCharGroup)
            cmap += "\(group.count) beginbfchar\n"
            for (glyph, scalar) in group {
                let units = Array(String(scalar).utf16)
                cmap += "<\(hex(glyph))> <"
                for unit in units {
                    cmap += hex(unit)
                }
                cmap += ">\n"
            }
            cmap += "endbfchar\n"
        }

        cmap += "endcmap\n"
        cmap += "CMapName currentdict /CMap defineresource pop\n"
        cmap += "end\n"
        cmap += "end\n"

        return cmap.utf8.map(Byte.init(bitPattern:))
    }

    private static let maxEntriesPerBFCharGroup = 100
}

extension ISO.`32000`.`2`.COS.Name {

    fileprivate init(given text: String) throws(ISO.`32000`.`2`.Writer.Error) {
        do throws(Error) {
            try self.init(text)
        } catch {
            throw .invalidName(text)
        }
    }

    fileprivate init<Value: RawRepresentable>(of value: Value) throws(ISO.`32000`.`2`.Writer.Error)
    where Value.RawValue == String {
        try self.init(given: value.rawValue)
    }
}
