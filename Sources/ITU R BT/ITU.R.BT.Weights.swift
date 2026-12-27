extension ITU.R.BT {
    @frozen public struct Weights: Hashable {
        public let red: UInt32
        public let green: UInt32
        public let blue: UInt32

        public init(red: UInt32, green: UInt32, blue: UInt32) {
            self.red = red
            self.green = green
            self.blue = blue
        }
    }
}

extension ITU.R.BT.Weights {
    public var total: UInt64 { UInt64(red) + UInt64(green) + UInt64(blue) }
}
