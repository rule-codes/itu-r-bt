extension ITU.R.BT {
    @frozen public struct Signal<System: ITU.R.BT.System>: Hashable {
        public let luma: Double
        public let blue: Double
        public let red: Double

        public init(luma: Double, blue: Double, red: Double) {
            self.luma = luma
            self.blue = blue
            self.red = red
        }
    }
}

extension ITU.R.BT.Signal {
    public init(red r: Double, green g: Double, blue b: Double) {
        let kr = System.kr
        let kb = System.kb
        let y = kr * r + (1 - kr - kb) * g + kb * b
        self.init(luma: y, blue: (b - y) / (2 * (1 - kb)), red: (r - y) / (2 * (1 - kr)))
    }

    public init(_ color: ITU.R.BT.Color<System>) {
        self.init(red: color.red, green: color.green, blue: color.blue)
    }

    public init(
        _ code: ITU.R.BT.Code<System>,
        depth: ITU.R.BT.Depth = .eight,
        range: ITU.R.BT.Range = .narrow
    ) {
        let luma = range.luma(depth)
        let chroma = range.chroma(depth)
        self.init(
            luma: (Double(code.luma) - luma.zero) / luma.scale,
            blue: (Double(code.blue) - chroma.zero) / chroma.scale,
            red: (Double(code.red) - chroma.zero) / chroma.scale
        )
    }

    public func quantised(
        depth: ITU.R.BT.Depth = .eight,
        range: ITU.R.BT.Range = .narrow
    ) -> ITU.R.BT.Code<System> {
        func code(_ value: Double, _ line: (scale: Double, zero: Double)) -> UInt16 {
            UInt16(max(0, min(depth.top, (line.scale * value + line.zero).rounded())))
        }
        let chroma = range.chroma(depth)
        return ITU.R.BT.Code(
            luma: code(luma, range.luma(depth)),
            blue: code(blue, chroma),
            red: code(red, chroma)
        )
    }
}
