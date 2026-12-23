extension ITU.R.BT {
    @frozen public struct Color<System: ITU.R.BT.System>: Hashable {
        public let red: Double
        public let green: Double
        public let blue: Double

        public init(red: Double, green: Double, blue: Double) {
            self.red = red
            self.green = green
            self.blue = blue
        }
    }
}

extension ITU.R.BT.Color {
    public init(_ signal: ITU.R.BT.Signal<System>) {
        let kr = System.kr
        let kb = System.kb
        let red = signal.luma + 2 * (1 - kr) * signal.red
        let blue = signal.luma + 2 * (1 - kb) * signal.blue
        self.init(
            red: red,
            green: (signal.luma - kr * red - kb * blue) / (1 - kr - kb),
            blue: blue
        )
    }
}
