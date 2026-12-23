extension ITU.R.BT {
    @frozen public struct Code<System: ITU.R.BT.System>: Hashable {
        public let luma: UInt16
        public let blue: UInt16
        public let red: UInt16

        public init(luma: UInt16, blue: UInt16, red: UInt16) {
            self.luma = luma
            self.blue = blue
            self.red = red
        }
    }
}
