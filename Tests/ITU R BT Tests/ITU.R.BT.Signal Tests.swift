import ITU_R_BT
import Testing

@Suite struct `ITU.R.BT.Signal Tests` {
    enum Quarters: ITU.R.BT.System {
        static let weights = ITU.R.BT.Weights(red: 1, green: 2, blue: 1)
    }

    @Test func `luma is the weighted sum, and each colour difference spans -0.5 to 0.5`() {
        #expect(Quarters.Signal(red: 1, green: 0, blue: 0) == .init(luma: 0.25, blue: -1.0 / 6, red: 0.5))
        #expect(Quarters.Signal(red: 0, green: 0, blue: 1) == .init(luma: 0.25, blue: 0.5, red: -1.0 / 6))
        #expect(Quarters.Signal(red: 1, green: 1, blue: 0).blue == -0.5)
        #expect(Quarters.Signal(Quarters.Color(red: 0, green: 1, blue: 1)).red == -0.5)
        #expect(Quarters.Signal(red: 1, green: 1, blue: 1) == .init(luma: 1, blue: 0, red: 0))
    }

    @Test(arguments: [
        (ITU.R.BT.Depth.eight, ITU.R.BT.Range.narrow, [16, 235, 16, 128, 240] as [UInt16]),
        (.ten, .narrow, [64, 940, 64, 512, 960]),
        (.eight, .full, [0, 255, 1, 128, 255]),
        (.ten, .full, [0, 1023, 1, 512, 1023]),
    ])
    func `each depth and range has its ends and its zero chroma`(
        depth: ITU.R.BT.Depth,
        range: ITU.R.BT.Range,
        ends: [UInt16]
    ) {
        func code(_ luma: Double, _ chroma: Double) -> Quarters.Code {
            Quarters.Signal(luma: luma, blue: chroma, red: chroma).quantised(depth: depth, range: range)
        }
        #expect(code(0, -0.5) == .init(luma: ends[0], blue: ends[2], red: ends[2]))
        #expect(code(1, 0) == .init(luma: ends[1], blue: ends[3], red: ends[3]))
        #expect(code(1, 0.5) == .init(luma: ends[1], blue: ends[4], red: ends[4]))
    }

    @Test func `a value outside the range of codes is clamped to its ends`() {
        let above = Quarters.Signal(luma: 2, blue: 2, red: 2)
        let below = Quarters.Signal(luma: -2, blue: -2, red: -2)
        #expect(above.quantised() == .init(luma: 255, blue: 255, red: 255))
        #expect(above.quantised(depth: .ten) == .init(luma: 1023, blue: 1023, red: 1023))
        #expect(below.quantised() == .init(luma: 0, blue: 0, red: 0))
    }

    @Test(arguments: [(ITU.R.BT.Depth.eight, 255 as UInt16), (.ten, 1023)])
    func `infinities and no number are quantised to an end of the codes`(depth: ITU.R.BT.Depth, top: UInt16) {
        let signal = Quarters.Signal(luma: .infinity, blue: -.infinity, red: .nan)
        #expect(signal.quantised(depth: depth) == .init(luma: top, blue: 0, red: top))
    }

    @Test(arguments: [ITU.R.BT.Range.narrow, .full])
    func `a code read as a signal is quantised to the same code`(range: ITU.R.BT.Range) {
        for value in UInt16(0)...255 {
            let code = Quarters.Code(luma: value, blue: value, red: 255 - value)
            #expect(Quarters.Signal(code, range: range).quantised(range: range) == code)
        }
        for value in UInt16(0)...1023 {
            let code = Quarters.Code(luma: value, blue: value, red: 1023 - value)
            #expect(Quarters.Signal(code, depth: .ten, range: range).quantised(depth: .ten, range: range) == code)
        }
    }
}
