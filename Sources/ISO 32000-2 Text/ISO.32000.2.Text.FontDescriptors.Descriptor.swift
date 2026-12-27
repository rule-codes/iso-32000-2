public import ISO_14496_22
public import ISO_32000_2_Syntax
public import ISO_32000_2_Terms_and_definitions

extension ISO.`32000`.`2`.Text.FontDescriptors {

    public struct Descriptor: Sendable, Equatable {

        public let fontName: ISO.`32000`.`2`.COS.Name

        public let flags: Options

        public let fontBBox: BoundingBox

        public let italicAngle: Double

        public let ascent: ISO.`32000`.`2`.FontDesign.Height

        public let descent: ISO.`32000`.`2`.FontDesign.Height

        public let leading: ISO.`32000`.`2`.FontDesign.Height

        public let capHeight: ISO.`32000`.`2`.FontDesign.Height

        public let xHeight: ISO.`32000`.`2`.FontDesign.Height

        public let stemV: ISO.`32000`.`2`.FontDesign.Width

        public let stemH: ISO.`32000`.`2`.FontDesign.Width?

        public let missingWidth: ISO.`32000`.`2`.FontDesign.Width

        public init(
            fontName: ISO.`32000`.`2`.COS.Name,
            fontBBox: BoundingBox,
            italicAngle: Double,
            ascent: ISO.`32000`.`2`.FontDesign.Height,
            descent: ISO.`32000`.`2`.FontDesign.Height,
            leading: ISO.`32000`.`2`.FontDesign.Height = .init(0),
            capHeight: ISO.`32000`.`2`.FontDesign.Height,
            xHeight: ISO.`32000`.`2`.FontDesign.Height,
            stemV: ISO.`32000`.`2`.FontDesign.Width,
            stemH: ISO.`32000`.`2`.FontDesign.Width? = nil,
            missingWidth: ISO.`32000`.`2`.FontDesign.Width = .init(0),
            flags: Options
        ) {
            self.fontName = fontName
            self.flags = flags
            self.fontBBox = fontBBox
            self.italicAngle = italicAngle
            self.ascent = ascent
            self.descent = descent
            self.leading = leading
            self.capHeight = capHeight
            self.xHeight = xHeight
            self.stemV = stemV
            self.stemH = stemH
            self.missingWidth = missingWidth
        }
    }
}

extension ISO.`32000`.`2`.Text.FontDescriptors.Descriptor {

    public init(
        fontFile: ISO.`14496`.`22`.FontFile,
        fontName: ISO.`32000`.`2`.COS.Name
    ) throws(ISO.`14496`.`22`.FontFile.ParsingError) {
        let unitsPerEm = try ISO.`32000`.`2`.Font.UnitsPerEm(fontFile)
        self.init(fontFile: fontFile, fontName: fontName, unitsPerEm: unitsPerEm)
    }

    init(
        fontFile: ISO.`14496`.`22`.FontFile,
        fontName: ISO.`32000`.`2`.COS.Name,
        unitsPerEm: ISO.`32000`.`2`.Font.UnitsPerEm
    ) {

        var flags: Options = []

        if fontFile.post.isFixedPitch {
            flags.insert(.fixedPitch)
        }

        flags.insert(.nonsymbolic)

        if fontFile.post.italicAngle != 0 {
            flags.insert(.italic)
        }

        func scale(_ value: Int32) -> Int {
            Int(value) * 1000 / unitsPerEm.count
        }

        let fontBBox = BoundingBox(
            llx: scale(Int32(fontFile.head.xMin)),
            lly: scale(Int32(fontFile.head.yMin)),
            urx: scale(Int32(fontFile.head.xMax)),
            ury: scale(Int32(fontFile.head.yMax))
        )

        let height = scale(Int32(fontFile.hhea.ascender))
        let ascent = ISO.`32000`.`2`.FontDesign.Height(height)
        let descent = ISO.`32000`.`2`.FontDesign.Height(scale(Int32(fontFile.hhea.descender)))
        let leading = ISO.`32000`.`2`.FontDesign.Height(scale(Int32(fontFile.hhea.lineGap)))

        let capHeight = ascent
        let xHeight = ISO.`32000`.`2`.FontDesign.Height(height * 2 / 3)

        let stemV = ISO.`32000`.`2`.FontDesign.Width(80)

        let missingWidth = ISO.`32000`.`2`.FontDesign.Width(
            scale(Int32(fontFile.hmtx.advanceWidth(for: 0)))
        )

        self.init(
            fontName: fontName,
            fontBBox: fontBBox,
            italicAngle: fontFile.post.italicAngle,
            ascent: ascent,
            descent: descent,
            leading: leading,
            capHeight: capHeight,
            xHeight: xHeight,
            stemV: stemV,
            missingWidth: missingWidth,
            flags: flags
        )
    }
}

extension ISO.`32000`.`2`.Text.FontDescriptors.Descriptor: Swift.Hashable {}
